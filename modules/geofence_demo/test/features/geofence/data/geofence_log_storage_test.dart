import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_log_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

/// Counts writes to verify a single read-modify-write per call.
base class _CountingPrefs extends InMemorySharedPreferencesAsync {
  _CountingPrefs() : super.empty();

  var writes = 0;

  @override
  Future<bool> setStringList(String key, List<String> value, SharedPreferencesOptions options) {
    writes++;
    return super.setStringList(key, value, options);
  }
}

void main() {
  late _CountingPrefs prefs;
  late GeofenceLogStorage storage;
  final t0 = DateTime.utc(2026, 10, 9, 12);

  GeofenceLogEntry entry(GeofenceLogType type, DateTime at, {String? zoneId = 'a'}) =>
      GeofenceLogEntry(type: type, timestamp: at, zoneId: zoneId);

  setUp(() {
    prefs = _CountingPrefs();
    SharedPreferencesAsyncPlatform.instance = prefs;
    storage = GeofenceLogStorage();
  });

  test('starts empty', () async {
    expect(await storage.load(), isEmpty);
  });

  test('stores newest entry first', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    await storage.add(entry(GeofenceLogType.exit, t0.add(const Duration(minutes: 5))));

    final log = await storage.load();

    expect(log.map((e) => e.type), [GeofenceLogType.exit, GeofenceLogType.enter]);
  });

  test('drops identical event within 30 seconds', () async {
    expect(await storage.add(entry(GeofenceLogType.enter, t0)), isTrue);
    expect(await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 10)))), isFalse);

    expect(await storage.load(), hasLength(1));
  });

  test('drops identical zone-less event within 30 seconds', () async {
    await storage.add(entry(GeofenceLogType.enter, t0, zoneId: null));
    final added = await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 1)), zoneId: null));

    expect(added, isFalse);
  });

  test('keeps identical event after 30 seconds', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    final added = await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 31))));

    expect(added, isTrue);
    expect(await storage.load(), hasLength(2));
  });

  test('keeps enter followed quickly by exit', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    final added = await storage.add(entry(GeofenceLogType.exit, t0.add(const Duration(seconds: 5))));

    expect(added, isTrue);
  });

  test('keeps same event of different zones within 30 seconds', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    final added = await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 2)), zoneId: 'b'));

    expect(added, isTrue);
    expect(await storage.load(), hasLength(2));
  });

  test('compares with the latest entry of the same zone', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 1)), zoneId: 'b'));

    final added = await storage.add(entry(GeofenceLogType.enter, t0.add(const Duration(seconds: 5))));

    expect(added, isFalse);
  });

  test('addAll returns only accepted entries in input order', () async {
    await storage.add(entry(GeofenceLogType.enter, t0, zoneId: 'b'));
    final at = t0.add(const Duration(seconds: 5));

    final accepted = await storage.addAll([
      entry(GeofenceLogType.enter, at, zoneId: 'a'),
      entry(GeofenceLogType.enter, at, zoneId: 'b'),
      entry(GeofenceLogType.enter, at, zoneId: 'c'),
    ]);

    expect(accepted.map((e) => e.zoneId), ['a', 'c']);
    // Newest first: the batch goes on top, last accepted entry first.
    expect((await storage.load()).map((e) => e.zoneId), ['c', 'a', 'b']);
  });

  test('addAll dedups inside one batch', () async {
    final accepted = await storage.addAll([entry(GeofenceLogType.enter, t0), entry(GeofenceLogType.enter, t0)]);

    expect(accepted, hasLength(1));
    expect(await storage.load(), hasLength(1));
  });

  test('addAll writes storage once per call', () async {
    await storage.addAll([
      entry(GeofenceLogType.enter, t0, zoneId: 'a'),
      entry(GeofenceLogType.enter, t0, zoneId: 'b'),
      entry(GeofenceLogType.enter, t0, zoneId: 'c'),
    ]);

    expect(prefs.writes, 1);
  });

  test('caps the log at 200 entries', () async {
    for (var i = 0; i < 205; i++) {
      await storage.add(entry(i.isEven ? GeofenceLogType.enter : GeofenceLogType.exit, t0.add(Duration(minutes: i))));
    }

    final log = await storage.load();

    expect(log, hasLength(200));
    expect(log.first.timestamp, t0.add(const Duration(minutes: 204)));
  });

  test('clear removes everything', () async {
    await storage.add(entry(GeofenceLogType.enter, t0));
    await storage.clear();

    expect(await storage.load(), isEmpty);
  });
}
