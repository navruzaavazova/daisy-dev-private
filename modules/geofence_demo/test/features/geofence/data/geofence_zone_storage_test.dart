import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_zone_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late GeofenceZoneStorage storage;

  GeofenceZone zone(String id, {String? name}) => GeofenceZone(
    id: id,
    name: name ?? 'Зона $id',
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 9, 12),
  );

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    storage = GeofenceZoneStorage();
  });

  test('starts empty', () async {
    expect(await storage.load(), isEmpty);
    expect(await storage.loadById(), isEmpty);
  });

  test('save appends new zones to the end', () async {
    await storage.save(zone('a'));
    await storage.save(zone('b'));

    expect((await storage.load()).map((z) => z.id), ['a', 'b']);
  });

  test('save upserts in place', () async {
    await storage.save(zone('a'));
    await storage.save(zone('b'));
    await storage.save(zone('a', name: 'Дом'));

    final zones = await storage.load();

    expect(zones.map((z) => z.id), ['a', 'b']);
    expect(zones.first.name, 'Дом');
  });

  test('remove deletes zone, unknown id is a no-op', () async {
    await storage.save(zone('a'));
    await storage.save(zone('b'));

    await storage.remove('a');
    await storage.remove('missing');

    expect((await storage.load()).map((z) => z.id), ['b']);
  });

  test('loadById maps zones by id', () async {
    await storage.save(zone('a'));
    await storage.save(zone('b'));

    final byId = await storage.loadById();

    expect(byId.keys, ['a', 'b']);
    expect(byId['b'], zone('b'));
  });

  test('skips corrupted elements and keeps the rest', () async {
    await storage.save(zone('a'));
    final prefs = SharedPreferencesAsync();
    final raw = await prefs.getStringList(GeofenceZoneStorage.storageKey);
    await prefs.setStringList(GeofenceZoneStorage.storageKey, ['not json', '{"id": "no_other_fields"}', ...?raw]);

    expect((await storage.load()).map((z) => z.id), ['a']);
  });

  test('clear removes everything', () async {
    await storage.save(zone('a'));
    await storage.clear();

    expect(await storage.load(), isEmpty);
  });
}
