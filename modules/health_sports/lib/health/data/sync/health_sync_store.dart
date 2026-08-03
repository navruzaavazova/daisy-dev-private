import 'dart:convert';

import 'package:common_base/common_base.dart';

/// Что уже уехало на бэкенд по одному бакету.
class HealthSyncEntry {
  const HealthSyncEntry({
    required this.activityId,
    required this.userId,
    required this.sentMetrics,
    required this.updatedAt,
  });

  final int activityId;

  /// Владелец активности. Приходит только в ответе на её создание, а при
  /// ретрае активность повторно не создаётся — без сохранённого `user`
  /// дослать health-запись было бы нечем.
  final int userId;

  /// `HealthMetric.id` уже привязанных измерений.
  final Set<String> sentMetrics;

  final DateTime updatedAt;
}

/// Локальное состояние импорта Apple Health / Google Fit в бэкенд.
///
/// Хранит время последнего синка и по каждому отправленному бакету —
/// id активности, её владельца и набор уже привязанных измерений.
///
/// Это быстрый путь, а не источник истины: `custom_activity_id` уникален на
/// бэкенде, поэтому потеря стора (переустановка, очистка данных) не рождает
/// дубли — только лишний перезасев. Двухфазная запись (`saveActivity` →
/// `markMeasurementSent`) даёт корректный ретрай на любом шаге: упавшее
/// посередине дошлётся, а активность второй раз не создастся.
///
/// JSON в SharedPreferences по образцу `TaskCalendarStore`:
/// ```json
/// {"v":1,"lastSyncAt":1754130000000,
///  "records":{"apple_health:h:2026-08-02T09":
///             {"a":412,"u":77,"m":["steps","calories"],"t":1754130000000}}}
/// ```
class HealthSyncStore {
  HealthSyncStore({
    required LocalStorage localStorage,
    required LocalStorageKey storageKey,
  })  : _localStorage = localStorage,
        _storageKey = storageKey;

  final LocalStorage _localStorage;
  final LocalStorageKey _storageKey;

  static const _schemaVersion = 1;

  /// Записи старше этого возраста выкидываются при каждой записи: окно синка
  /// не уходит дальше суток назад, так что помнить больше незачем, а стор
  /// не должен расти бесконечно.
  static const _retention = Duration(days: 7);

  /// Декодированный снимок. Кэшируем: за один прогон стор читается по разу на
  /// бакет и пишется по разу на измерение, а jsonDecode на каждый чих —
  /// пустая работа. Писать в этот ключ больше некому, так что кэш не
  /// разъедется.
  _Snapshot? _cache;

  DateTime? get lastSyncAt => _read().lastSyncAt;

  HealthSyncEntry? entryFor(String bucketKey) => _read().entries[bucketKey];

  /// Активность создана — фиксируем id и владельца до отправки измерений.
  Future<void> saveActivity(
    String bucketKey, {
    required int activityId,
    required int userId,
    required DateTime now,
  }) {
    final snapshot = _read();
    final existing = snapshot.entries[bucketKey];
    snapshot.entries[bucketKey] = HealthSyncEntry(
      activityId: activityId,
      userId: userId,
      sentMetrics: existing?.sentMetrics ?? <String>{},
      updatedAt: now,
    );
    return _write(snapshot, now: now);
  }

  /// Измерение успешно привязано к активности.
  Future<void> markMeasurementSent(
    String bucketKey,
    String metricId, {
    required DateTime now,
  }) {
    final snapshot = _read();
    final existing = snapshot.entries[bucketKey];
    if (existing == null) return Future<void>.value();
    snapshot.entries[bucketKey] = HealthSyncEntry(
      activityId: existing.activityId,
      userId: existing.userId,
      sentMetrics: {...existing.sentMetrics, metricId},
      updatedAt: now,
    );
    return _write(snapshot, now: now);
  }

  /// Заливает состояние, вычитанное с бэкенда. Существующие записи
  /// перетираются: сервер авторитетнее локального кэша.
  Future<void> mergeEntries(
    Map<String, HealthSyncEntry> entries, {
    required DateTime now,
  }) {
    if (entries.isEmpty) return Future<void>.value();
    final snapshot = _read()..entries.addAll(entries);
    return _write(snapshot, now: now);
  }

  Future<void> saveLastSyncAt(DateTime at) {
    final snapshot = _read()..lastSyncAt = at;
    return _write(snapshot, now: at);
  }

  Future<void> clear() {
    _cache = null;
    return _localStorage.remove(_storageKey);
  }

  _Snapshot _read() {
    final cached = _cache;
    if (cached != null) return cached;

    final snapshot = _decode(_localStorage.getString(_storageKey));
    _cache = snapshot;
    return snapshot;
  }

  _Snapshot _decode(String? raw) {
    if (raw == null || raw.isEmpty) return _Snapshot.empty();
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      // Чужая или устаревшая схема — начинаем с нуля. Бэкенд отсеет дубли по
      // уникальному custom_activity_id, так что это безопасно.
      if (decoded['v'] != _schemaVersion) return _Snapshot.empty();

      final lastSyncMillis = decoded['lastSyncAt'];
      final records = decoded['records'];

      final entries = <String, HealthSyncEntry>{};
      if (records is Map<String, dynamic>) {
        for (final record in records.entries) {
          final value = record.value;
          if (value is! Map<String, dynamic>) continue;
          final activityId = value['a'];
          final userId = value['u'];
          final updatedAt = value['t'];
          if (activityId is! int || userId is! int || updatedAt is! int) {
            continue;
          }
          final metrics = value['m'];
          entries[record.key] = HealthSyncEntry(
            activityId: activityId,
            userId: userId,
            sentMetrics: metrics is List
                ? metrics.whereType<String>().toSet()
                : <String>{},
            updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAt),
          );
        }
      }

      return _Snapshot(
        lastSyncAt: lastSyncMillis is int
            ? DateTime.fromMillisecondsSinceEpoch(lastSyncMillis)
            : null,
        entries: entries,
      );
    } catch (_) {
      // Битый JSON не должен ронять синк — худшее следствие пустого стора это
      // один перезасев с бэкенда.
      return _Snapshot.empty();
    }
  }

  Future<void> _write(_Snapshot snapshot, {required DateTime now}) {
    final cutoff = now.subtract(_retention);
    snapshot.entries.removeWhere((_, entry) => entry.updatedAt.isBefore(cutoff));
    _cache = snapshot;

    return _localStorage.setString(
      _storageKey,
      jsonEncode({
        'v': _schemaVersion,
        if (snapshot.lastSyncAt != null)
          'lastSyncAt': snapshot.lastSyncAt!.millisecondsSinceEpoch,
        'records': {
          for (final entry in snapshot.entries.entries)
            entry.key: {
              'a': entry.value.activityId,
              'u': entry.value.userId,
              'm': entry.value.sentMetrics.toList(),
              't': entry.value.updatedAt.millisecondsSinceEpoch,
            },
        },
      }),
    );
  }
}

class _Snapshot {
  _Snapshot({required this.lastSyncAt, required this.entries});

  _Snapshot.empty()
      : lastSyncAt = null,
        entries = <String, HealthSyncEntry>{};

  DateTime? lastSyncAt;
  final Map<String, HealthSyncEntry> entries;
}
