import 'dart:io';

import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';
import 'package:talker/talker.dart';

/// Доменный статус Health Connect — чтобы presentation не тянул типы плагина.
enum HealthConnectAvailability {
  available,

  /// Провайдера нет: до Android 14 это отдельное приложение из Play, а на части
  /// прошивок (MIUI/HyperOS) его нет вовсе.
  notInstalled,

  /// Провайдер есть, но версия старая — нужен апдейт из Play.
  updateRequired,
}

/// Прочитать Health Connect не удалось — это НЕ то же самое, что «данных нет».
///
/// Разница принципиальна для [HealthBackendSyncService]: на пустом результате
/// он считает прогон успешным и двигает `lastSyncAt`. Если под пустотой
/// пряталась ошибка чтения, окно теряется навсегда — перехлёст следующего
/// прогона всего два часа.
class HealthConnectReadFailure implements Exception {
  const HealthConnectReadFailure(this.message);

  final String message;

  @override
  String toString() => 'HealthConnectReadFailure: $message';
}

class GoogleFitService {
  GoogleFitService({required Talker logger}) : _logger = logger;

  final Talker _logger;
  final Health _health = Health();

  bool _configured = false;

  /// Суммируемые типы, которые Health Connect умеет сложить сам.
  ///
  /// Сырые записи для них читать нельзя: HC хранит данные каждого приложения
  /// отдельно, и если шаги пишут и телефон, и часы, и Samsung Health — это три
  /// набора записей за один интервал. Плагин их не схлопнет (`removeDuplicates`
  /// сравнивает точки по `uuid` и имени пакета), так что наша сумма выросла бы
  /// кратно числу источников. Родная агрегация HC перекрытия разруливает.
  static const _aggregatedTypes = <HealthDataType>[
    HealthDataType.STEPS,
    HealthDataType.DISTANCE_DELTA,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.TOTAL_CALORIES_BURNED,
  ];

  /// Остальное читаем записями как есть: агрегата для них либо нет, либо он не
  /// тот (`HEART_RATE` плагин агрегирует в `MEASUREMENTS_COUNT` — это
  /// количество замеров, а не среднее), а сессиям нужен `uuid`, которого
  /// агрегированный ответ не содержит.
  ///
  /// Стадий сна (DEEP / LIGHT / REM / AWAKE / OUT_OF_BED / UNKNOWN) здесь нет
  /// намеренно. Health Connect отдаёт их как подотрезки той же
  /// `SleepSessionRecord`, из которой получаются `SLEEP_ASLEEP` и
  /// `SLEEP_SESSION`, — потребителям (см. [pickSleepType]) они не нужны, а
  /// каждый лишний тип стоит отдельного роундтрипа через канал.
  static const _rawTypes = <HealthDataType>[
    HealthDataType.HEART_RATE,
    HealthDataType.WORKOUT,
    HealthDataType.SLEEP_ASLEEP,
    HealthDataType.SLEEP_SESSION,
    HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
    HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    HealthDataType.RESPIRATORY_RATE,
    HealthDataType.SPEED,
  ];

  /// Полный список — для запроса разрешений: гранты нужны на всё, что читаем,
  /// независимо от способа чтения.
  static const _types = <HealthDataType>[..._aggregatedTypes, ..._rawTypes];

  /// Суммируемые типы дашборда — без total: калории в покое пользователю не
  /// показываем. На пустом дне HC досчитывает total по BMR, и карточка сразу
  /// после подключения показывала ~1200 ккал, хотя человек ничего не делал.
  static const _dashboardAggregatedTypes = <HealthDataType>[
    HealthDataType.STEPS,
    HealthDataType.DISTANCE_DELTA,
    HealthDataType.ACTIVE_ENERGY_BURNED,
  ];

  static const _dashboardRawTypes = <HealthDataType>[
    ..._dashboardAggregatedTypes,
    ..._rawTypes,
  ];

  /// Слайс агрегации: движок синка складывает данные в часовые бакеты, так что
  /// и агрегат просим часовой.
  static const _hourSeconds = 3600;

  /// Ключевой тип для проверки «подключён ли аккаунт»: он всегда входит в
  /// запрос разрешений, и по нему грант однозначен.
  static const _coreTypes = <HealthDataType>[HealthDataType.STEPS];

  static List<HealthDataAccess> _readAccess(List<HealthDataType> types) =>
      List<HealthDataAccess>.filled(types.length, HealthDataAccess.READ);

  /// Плагин требует configure() до любого обращения — иначе deviceId пустой.
  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  /// Без этой проверки любой вызов плагина на устройстве без Health Connect
  /// бросает UnsupportedError.
  Future<HealthConnectAvailability> checkAvailability() async {
    await _ensureConfigured();
    final status = await _health.getHealthConnectSdkStatus();
    return switch (status) {
      HealthConnectSdkStatus.sdkAvailable => HealthConnectAvailability.available,
      HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired =>
        HealthConnectAvailability.updateRequired,
      _ => HealthConnectAvailability.notInstalled,
    };
  }

  /// На iOS плагин рапортует Health Connect как доступный (его там нет по
  /// определению), поэтому платформу проверяем сами: иначе сервис пошёл бы
  /// читать HealthKit и выдавать его данные за Google Fit.
  Future<bool> isAvailable() async {
    if (!Platform.isAndroid) return false;
    await _ensureConfigured();
    return _health.isHealthConnectAvailable();
  }

  /// Открывает Play Store на странице Health Connect — и для установки, и для
  /// обновления устаревшего провайдера.
  Future<void> installHealthConnect() => _health.installHealthConnect();

  /// Проверка «подключён ли Google Fit» по ключевому типу (STEPS). Полный
  /// список типов для этого не годится: один невыданный необязательный тип
  /// заставит hasPermissions вернуть false, хотя аккаунт реально подключён.
  Future<bool> hasCorePermissions() async {
    if (!await isAvailable()) return false;
    final granted = await _health.hasPermissions(
      _coreTypes,
      permissions: _readAccess(_coreTypes),
    );
    return granted == true;
  }

  Future<bool> requestPermissions() async {
    if (!await isAvailable()) return false;

    // Google Fit тоже через этот метод работает
    return _health.requestAuthorization(
      _types,
      permissions: _readAccess(_types),
    );
  }

  /// Данные для отправки на бэкенд. Без границ отдаёт последние сутки; синк
  /// передаёт своё окно — от прошлой успешной отправки, чтобы не перечитывать
  /// уже залитое.
  ///
  /// Суммируемые типы приезжают часовыми агрегатами HC — ровно в той нарезке,
  /// в которой их ждёт [HealthBucketBuilder].
  ///
  /// Бросает [HealthConnectReadFailure], если источник недоступен или чтение
  /// провалилось целиком.
  Future<List<ActivityHealthRecord>> fetchHealthData({
    DateTime? startTime,
    DateTime? endTime,
  }) {
    return _fetchHealthData(
      startTime: startTime,
      endTime: endTime,
      aggregateHourly: true,
    );
  }

  /// Данные для дашборда.
  ///
  /// Сырые записи нужны для деталей: карточки показывают отдельные замеры с их
  /// интервалами, а `totalActiveDuration` считает union реальных отрезков
  /// активности — на часовых агрегатах он выродился бы в «сколько часов было
  /// хоть что-то».
  ///
  /// А суммируемые метрики берём у самого Health Connect — сырым записям тут
  /// верить нельзя, см. [_aggregatedRecords].
  Future<HealthDashboardMetrics> fetchDashboardMetrics() async {
    final start = _startOfToday();
    final now = DateTime.now();
    final records = await _fetchHealthData(
      startTime: start,
      endTime: now,
      aggregateHourly: false,
    );

    return HealthDashboardMetrics.fromRecords(
      sourceName: 'Google Fit',
      records: records,
      aggregated: await _aggregatedRecords(from: start, to: now),
    );
  }

  /// Почасовые суммы за окно, посчитанные самим Health Connect.
  ///
  /// Две причины не складывать сырые записи руками:
  ///
  /// 1. HC хранит данные каждого приложения отдельно. Телефон, часы и Samsung
  ///    Health за один интервал дадут три набора записей, а `removeDuplicates`
  ///    плагина сравнивает точки по `uuid` — то есть не схлопнет ничего.
  /// 2. Запрос за сегодня возвращает и запись, которая началась вчера
  ///    в 22:00, — целиком, вместе со вчерашним расходом внутри. Агрегат режет
  ///    по границам окна, сырая выборка — нет.
  ///
  /// Второе как раз и даёт «в Google Fit 500, у нас 1200»: суточная запись
  /// калорий приезжает во вчерашнем объёме плюс сегодняшний.
  ///
  /// Отдаём именно записи, а не сумму: из них строится и число на карточке, и
  /// список замеров под ней — иначе одно разойдётся с другим.
  Future<List<ActivityHealthRecord>> _aggregatedRecords({
    required DateTime from,
    required DateTime to,
  }) async {
    final records = <ActivityHealthRecord>[];

    for (final type in _dashboardAggregatedTypes) {
      try {
        final items = await _health.getHealthIntervalDataFromTypes(
          startDate: from,
          endDate: to,
          types: [type],
          interval: _hourSeconds,
        );
        final typeRecords = _toRecords(items);
        // Пустой или нулевой агрегат — это не «за час ничего не было», а
        // молчаливый отказ: getAggregateData на любой ошибке (нет гранта,
        // метрика не поддержана прошивкой) отвечает success(null), и сюда
        // приезжает пустота. Отдать её наружу нельзя — потребитель выбросит
        // сырые записи этого типа и обнулит метрику.
        final sum = typeRecords.fold<double>(
          0,
          (acc, r) => acc + (readNumericHealthValue(r.value) ?? 0),
        );
        if (sum > 0) records.addAll(typeRecords);
      } catch (e, st) {
        _logger.handle(e, st, '[google_fit] aggregate ${type.name} failed');
      }
    }

    _logRecords('aggregate', records, from);

    return records;
  }

  List<ActivityHealthRecord> _toRecords(List<HealthDataPoint> points) {
    return points
        .map(
          (e) => ActivityHealthRecord(
            id: e.uuid,
            type: e.typeString,
            value: e.value,
            unit: e.unitString,
            startTime: e.dateFrom,
            endTime: e.dateTo,
          ),
        )
        .toList();
  }

  Future<List<ActivityHealthRecord>> _fetchHealthData({
    required bool aggregateHourly,
    DateTime? startTime,
    DateTime? endTime,
  }) async {
    if (!await isAvailable()) {
      throw const HealthConnectReadFailure('Health Connect is not available');
    }

    final now = DateTime.now();
    final start = startTime ?? now.subtract(const Duration(days: 1));
    final end = endTime ?? now;

    final data = <HealthDataPoint>[];
    var failed = 0;

    final rawTypes = aggregateHourly ? _rawTypes : _dashboardRawTypes;
    final aggregatedTypes =
        aggregateHourly ? _aggregatedTypes : const <HealthDataType>[];

    // Читаем по одному типу, а не пачкой, ровно ради изоляции: отозванный на
    // конкретный тип грант или неподдерживаемая прошивкой запись роняют
    // только свой тип, остальные доезжают.
    for (final type in rawTypes) {
      try {
        final items = await _health.getHealthDataFromTypes(
          startTime: start,
          endTime: end,
          types: [type],
        );
        data.addAll(items);
      } catch (e, st) {
        failed++;
        _logger.handle(e, st, '[google_fit] read ${type.name} failed');
      }
    }

    // Агрегат режет окно слайсами ОТ переданного начала, а не по стенным
    // часам: со стартом в 10:37 слайсы поедут как 10:37–11:37, и часовые
    // бакеты разъедутся с границами часов. Поэтому округляем вниз до часа —
    // лишний прихваченный кусок безвреден, стор дедуплицирует по метрике.
    final aggregateStart = _floorToHour(start);
    for (final type in aggregatedTypes) {
      try {
        final items = await _health.getHealthIntervalDataFromTypes(
          startDate: aggregateStart,
          endDate: end,
          types: [type],
          interval: _hourSeconds,
        );
        data.addAll(items);
      } catch (e, st) {
        failed++;
        _logger.handle(e, st, '[google_fit] aggregate ${type.name} failed');
      }
    }

    final attempted = rawTypes.length + aggregatedTypes.length;

    // Упало всё — это отказ источника, а не «сегодня нечего показать»:
    // провайдер лёг или обновляется, и плагин бросает UnsupportedError. Молча
    // вернуть пустой список нельзя, иначе движок синка запишет прогон в
    // успешные и сдвинет курсор мимо непрочитанных данных.
    //
    // Отзыв гранта сюда НЕ попадает: Health Connect на невыданный тип отдаёт
    // пустой список, а не ошибку (HealthDataReader фильтрует типы по
    // getGrantedPermissions). От этого страхует гейт hasPermission() в движке
    // синка — без гранта на STEPS прогон вообще не начнётся.
    if (failed == attempted) {
      throw HealthConnectReadFailure(
        'all $attempted health data types failed to read',
      );
    }

    final records = _toRecords(data);
    _logRecords('read', records, start);
    return records;
  }

  DateTime _startOfToday() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime _floorToHour(DateTime value) =>
      DateTime(value.year, value.month, value.day, value.hour);

  static String _stamp(DateTime value) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(value.month)}-${two(value.day)} '
        '${two(value.hour)}:${two(value.minute)}';
  }

  /// Сводка прочитанного в лог: по каждому типу — сколько записей, их сумма и
  /// реальные границы.
  ///
  /// Стоит копейки, а закрывает главный вопрос при расхождении с
  /// приложением-источником: запись, начавшаяся вчера, видна в границах сразу,
  /// и не нужно гадать, откуда лишние сотни килокалорий.
  void _logRecords(
    String tag,
    List<ActivityHealthRecord> records,
    DateTime from,
  ) {
    if (records.isEmpty) {
      _logger.debug('[google_fit] $tag from ${_stamp(from)}: пусто');
      return;
    }

    final byType = <String, List<ActivityHealthRecord>>{};
    for (final record in records) {
      (byType[record.type.toUpperCase()] ??= []).add(record);
    }

    final lines = <String>[];
    for (final entry in byType.entries) {
      var sum = 0.0;
      var earliest = entry.value.first.startTime;
      var latest = entry.value.first.endTime;
      for (final record in entry.value) {
        sum += readNumericHealthValue(record.value) ?? 0;
        if (record.startTime.isBefore(earliest)) earliest = record.startTime;
        if (record.endTime.isAfter(latest)) latest = record.endTime;
      }
      final straddles = earliest.isBefore(from) ? ' ВЫХОДИТ ЗА ОКНО' : '';
      lines.add(
        '  ${entry.key}: n=${entry.value.length} '
        'sum=${sum.toStringAsFixed(1)} '
        '${_stamp(earliest)}–${_stamp(latest)}$straddles',
      );
    }

    _logger.debug(
      '[google_fit] $tag from ${_stamp(from)}\n${lines.join('\n')}',
    );
  }
}

/// Источник Google Fit / Health Connect для общего движка синка.
class GoogleFitSyncSource implements HealthSyncSource {
  const GoogleFitSyncSource({required GoogleFitService service})
      : _service = service;

  final GoogleFitService _service;

  @override
  String get source => 'google_fit';

  @override
  String get sourceName => 'Google Fit';

  @override
  int get subCategory => 7;

  /// Health Connect, в отличие от HealthKit, отдаёт реальный статус — можно
  /// спрашивать систему, а не полагаться на локальный флаг.
  @override
  Future<bool> hasPermission() => _service.hasCorePermissions();

  @override
  Future<List<ActivityHealthRecord>> fetchRecords({
    required DateTime start,
    required DateTime end,
  }) {
    return _service.fetchHealthData(startTime: start, endTime: end);
  }
}

class ImportGoogleFitService {
  ImportGoogleFitService({
    required GoogleFitService googleFitService,
    required GoogleFitPermissionStorage permissionStorage,
    required HealthBackendSyncService syncService,
  })  : _googleFitService = googleFitService,
        _permissionStorage = permissionStorage,
        _syncService = syncService;

  final GoogleFitService _googleFitService;
  final GoogleFitPermissionStorage _permissionStorage;
  final HealthBackendSyncService _syncService;

  Future<bool> requestPermission() async {
    final authorized = await _googleFitService.requestPermissions();
    await _permissionStorage.saveSyncEnabled(authorized);
    return authorized;
  }

  /// [force] обходит троттлинг: ручной тап по кнопке импорта должен сработать
  /// сразу, фоновый заход на экран — нет.
  Future<HealthSyncResult> import({bool force = true}) {
    return _syncService.sync(force: force);
  }
}
