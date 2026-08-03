import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_sports/health_sports.dart';

import 'fake_local_storage.dart';

void main() {
  late FakeLocalStorage storage;
  late HealthSyncStore store;

  final now = DateTime(2026, 8, 2, 11, 30);

  /// Новый стор поверх того же хранилища — обходит in-memory кэш и проверяет,
  /// что состояние действительно легло в prefs.
  HealthSyncStore reopen() => HealthSyncStore(
        localStorage: storage,
        storageKey: LocalStorageKey.appleHealthSyncState,
      );

  setUp(() {
    storage = FakeLocalStorage();
    store = reopen();
  });

  test('пустой стор ничего не знает', () {
    expect(store.lastSyncAt, isNull);
    expect(store.entryFor('apple_health:h:2026-08-02T09'), isNull);
  });

  test('round-trip активности и метрик через prefs', () async {
    await store.saveActivity('key', activityId: 412, userId: 77, now: now);
    await store.markMeasurementSent('key', 'steps', now: now);
    await store.markMeasurementSent('key', 'calories', now: now);
    await store.saveLastSyncAt(now);

    final entry = reopen().entryFor('key');
    expect(entry, isNotNull);
    expect(entry!.activityId, 412);
    expect(entry.userId, 77);
    expect(entry.sentMetrics, {'steps', 'calories'});
    expect(reopen().lastSyncAt, now);
  });

  test('user сохраняется вместе с activityId — без него ретрай слепой',
      () async {
    await store.saveActivity('key', activityId: 1, userId: 99, now: now);

    // Владелец приходит только в ответе на создание активности, а при ретрае
    // активность повторно не создаётся.
    expect(reopen().entryFor('key')!.userId, 99);
  });

  test('markMeasurementSent не создаёт запись на пустом месте', () async {
    await store.markMeasurementSent('unknown', 'steps', now: now);

    expect(reopen().entryFor('unknown'), isNull);
  });

  test('битый JSON не роняет стор', () {
    storage.values[LocalStorageKey.appleHealthSyncState] = '{not json';

    final fresh = reopen();
    expect(fresh.lastSyncAt, isNull);
    expect(fresh.entryFor('key'), isNull);
  });

  test('чужая версия схемы игнорируется', () {
    storage.values[LocalStorageKey.appleHealthSyncState] =
        '{"v":999,"records":{"key":{"a":1,"u":2,"m":["steps"],"t":1}}}';

    expect(reopen().entryFor('key'), isNull);
  });

  test('записи старше недели выкидываются при следующей записи', () async {
    final old = now.subtract(const Duration(days: 8));
    await store.saveActivity('stale', activityId: 1, userId: 1, now: old);
    expect(reopen().entryFor('stale'), isNotNull);

    // Любая запись «сейчас» подрезает хвост.
    await store.saveActivity('fresh', activityId: 2, userId: 1, now: now);

    final fresh = reopen();
    expect(fresh.entryFor('stale'), isNull);
    expect(fresh.entryFor('fresh'), isNotNull);
  });

  test('свежие записи прунинг не трогает', () async {
    final recent = now.subtract(const Duration(days: 3));
    await store.saveActivity('recent', activityId: 1, userId: 1, now: recent);
    await store.saveActivity('new', activityId: 2, userId: 1, now: now);

    expect(reopen().entryFor('recent'), isNotNull);
  });

  test('mergeEntries перетирает локальное состояние серверным', () async {
    await store.saveActivity('key', activityId: 1, userId: 1, now: now);
    await store.markMeasurementSent('key', 'steps', now: now);

    await store.mergeEntries({
      'key': HealthSyncEntry(
        activityId: 500,
        userId: 77,
        sentMetrics: const {'steps', 'calories'},
        updatedAt: now,
      ),
    }, now: now);

    final entry = reopen().entryFor('key')!;
    expect(entry.activityId, 500);
    expect(entry.sentMetrics, {'steps', 'calories'});
  });

  test('clear стирает всё', () async {
    await store.saveActivity('key', activityId: 1, userId: 1, now: now);
    await store.saveLastSyncAt(now);

    await store.clear();

    expect(storage.values[LocalStorageKey.appleHealthSyncState], isNull);
    expect(reopen().lastSyncAt, isNull);
  });

  test('источники не делят состояние', () async {
    await store.saveActivity('key', activityId: 1, userId: 1, now: now);

    final google = HealthSyncStore(
      localStorage: storage,
      storageKey: LocalStorageKey.googleFitSyncState,
    );

    expect(google.entryFor('key'), isNull);
  });
}
