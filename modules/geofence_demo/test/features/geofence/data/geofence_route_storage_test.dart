import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_route_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late GeofenceRouteStorage storage;
  final t0 = DateTime.utc(2026, 10, 12, 8);

  GeofenceRoute route(String id, String from, String to, {String? name}) =>
      GeofenceRoute(id: id, fromZoneId: from, toZoneId: to, name: name, createdAt: t0);

  RouteDismissal dismissal(String from, String to) => RouteDismissal(fromZoneId: from, toZoneId: to, dismissedAt: t0);

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    storage = GeofenceRouteStorage();
  });

  test('starts empty', () async {
    expect(await storage.load(), isEmpty);
    expect(await storage.loadDismissals(), isEmpty);
  });

  test('save appends; upsert keeps the position', () async {
    await storage.save(route('r1', 'a', 'b'));
    await storage.save(route('r2', 'b', 'a'));
    await storage.save(route('r1', 'a', 'b', name: 'На работу'));

    final routes = await storage.load();
    expect(routes.map((r) => r.id), ['r1', 'r2']);
    expect(routes.first.name, 'На работу');
  });

  test('remove; unknown id is a no-op', () async {
    await storage.save(route('r1', 'a', 'b'));
    await storage.save(route('r2', 'b', 'a'));

    await storage.remove('r1');
    await storage.remove('missing');

    expect((await storage.load()).map((r) => r.id), ['r2']);
  });

  test('removeForZone removes routes and dismissals by from/to', () async {
    await storage.save(route('r1', 'a', 'b'));
    await storage.save(route('r2', 'c', 'a'));
    await storage.save(route('r3', 'b', 'c'));
    await storage.writeDismissals([dismissal('a', 'c'), dismissal('b', 'a'), dismissal('c', 'b')]);

    await storage.removeForZone('a');

    expect((await storage.load()).map((r) => r.id), ['r3']);
    expect(await storage.loadDismissals(), [dismissal('c', 'b')]);
  });

  test('retainZones drops everything outside the set', () async {
    await storage.save(route('r1', 'a', 'b'));
    await storage.save(route('r2', 'a', 'x'));
    await storage.save(route('r3', 'y', 'b'));
    await storage.writeDismissals([dismissal('b', 'a'), dismissal('x', 'a')]);

    await storage.retainZones({'a', 'b'});

    expect((await storage.load()).map((r) => r.id), ['r1']);
    expect(await storage.loadDismissals(), [dismissal('b', 'a')]);
  });

  test('clear wipes both keys', () async {
    await storage.save(route('r1', 'a', 'b'));
    await storage.writeDismissals([dismissal('a', 'b')]);

    await storage.clear();

    final prefs = SharedPreferencesAsync();
    expect(await prefs.getStringList(GeofenceRouteStorage.routesKey), isNull);
    expect(await prefs.getStringList(GeofenceRouteStorage.dismissalsKey), isNull);
  });

  test('corrupted elements are skipped', () async {
    final prefs = SharedPreferencesAsync();
    await prefs.setStringList(GeofenceRouteStorage.routesKey, [
      jsonEncode(route('r1', 'a', 'b').toJson()),
      '{not json',
      jsonEncode({'id': 'r2'}),
      jsonEncode(route('r3', 'b', 'a').toJson()),
    ]);
    await prefs.setStringList(GeofenceRouteStorage.dismissalsKey, ['[]', jsonEncode(dismissal('a', 'b').toJson())]);

    expect((await storage.load()).map((r) => r.id), ['r1', 'r3']);
    expect(await storage.loadDismissals(), [dismissal('a', 'b')]);
  });

  test('writeDismissals replaces the list', () async {
    await storage.writeDismissals([dismissal('a', 'b'), dismissal('b', 'a')]);
    await storage.writeDismissals([dismissal('c', 'a')]);

    expect(await storage.loadDismissals(), [dismissal('c', 'a')]);
  });
}
