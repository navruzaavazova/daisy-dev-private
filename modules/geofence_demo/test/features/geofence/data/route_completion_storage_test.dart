import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/route_completion_storage.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late RouteCompletionStorage storage;
  final t0 = DateTime.utc(2026, 10, 12, 8);

  RouteCompletion completion(String routeId, int departedMinute) => RouteCompletion(
    routeId: routeId,
    routeName: 'Дом → Работа',
    fromZoneId: 'a',
    toZoneId: 'b',
    departedAt: t0.add(Duration(minutes: departedMinute)),
    arrivedAt: t0.add(Duration(minutes: departedMinute + 20)),
  );

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    storage = RouteCompletionStorage();
  });

  test('newest first', () async {
    await storage.addAll([completion('r1', 0)]);
    await storage.addAll([completion('r1', 60), completion('r2', 60)]);

    expect(await storage.load(), [completion('r2', 60), completion('r1', 60), completion('r1', 0)]);
  });

  test('duplicate (routeId, departedAt) is rejected, also within a batch', () async {
    await storage.addAll([completion('r1', 0)]);

    final accepted = await storage.addAll([completion('r1', 0), completion('r2', 0), completion('r2', 0)]);
    // Same moment in local time is still a duplicate.
    final local = RouteCompletion(
      routeId: 'r1',
      fromZoneId: 'a',
      toZoneId: 'b',
      departedAt: t0.toLocal(),
      arrivedAt: t0.toLocal(),
    );
    final again = await storage.addAll([local]);

    expect(accepted, [completion('r2', 0)]);
    expect(again, isEmpty);
    expect(await storage.load(), hasLength(2));
  });

  test('another departedAt is accepted', () async {
    await storage.addAll([completion('r1', 0)]);

    final accepted = await storage.addAll([completion('r1', 1)]);

    expect(accepted, hasLength(1));
    expect(await storage.load(), hasLength(2));
  });

  test('keeps at most 100', () async {
    await storage.addAll([for (var i = 0; i < 99; i++) completion('r1', i)]);
    await storage.addAll([completion('r1', 1000), completion('r1', 1001)]);

    final stored = await storage.load();
    expect(stored, hasLength(100));
    expect(stored.first, completion('r1', 1001));
    // The oldest one is gone.
    expect(stored.last, completion('r1', 1));
  });

  test('corrupted elements are skipped', () async {
    await storage.addAll([completion('r1', 0)]);
    final prefs = SharedPreferencesAsync();
    final raw = await prefs.getStringList(RouteCompletionStorage.storageKey);
    await prefs.setStringList(RouteCompletionStorage.storageKey, ['{broken', ...raw!, '{"routeId": 1}']);

    expect(await storage.load(), [completion('r1', 0)]);
  });

  test('clear', () async {
    await storage.addAll([completion('r1', 0)]);

    await storage.clear();

    expect(await storage.load(), isEmpty);
  });
}
