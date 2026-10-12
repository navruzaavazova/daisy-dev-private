import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_route_storage.dart';
import 'package:geofence_demo/features/geofence/data/geofence_zone_storage.dart';
import 'package:geofence_demo/features/geofence/data/route_repository.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route_exception.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late GeofenceZoneStorage zoneStorage;
  late GeofenceRouteStorage routeStorage;
  late RouteRepository repository;
  late int nextId;
  late DateTime now;

  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  RouteDismissal dismissal(String from, String to, DateTime at) =>
      RouteDismissal(fromZoneId: from, toZoneId: to, dismissedAt: at);

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    zoneStorage = GeofenceZoneStorage();
    routeStorage = GeofenceRouteStorage();
    nextId = 0;
    // Local time on purpose: createdAt must be stored in UTC.
    now = DateTime(2026, 10, 12, 9);
    repository = RouteRepository(
      zoneStorage: zoneStorage,
      routeStorage: routeStorage,
      now: () => now,
      generateId: () => 'r_${++nextId}',
    );
    await zoneStorage.save(zone('home', 'Дом'));
    await zoneStorage.save(zone('work', 'Работа'));
    await zoneStorage.save(zone('gym', 'Спортзал'));
  });

  group('addRoute', () {
    test('stores the route with id and UTC createdAt', () async {
      final route = await repository.addRoute(fromZoneId: 'home', toZoneId: 'work', name: '  На работу ');

      expect(route.id, 'r_1');
      expect(route.name, 'На работу');
      expect(route.createdAt.isUtc, isTrue);
      expect(route.createdAt, now.toUtc());
      expect(await routeStorage.load(), [route]);
    });

    test('blank or automatic name is stored as null', () async {
      final blank = await repository.addRoute(fromZoneId: 'home', toZoneId: 'work', name: '  ');
      final auto = await repository.addRoute(fromZoneId: 'work', toZoneId: 'home', name: 'Работа → Дом');

      expect(blank.name, isNull);
      expect(auto.name, isNull);
    });

    test('clears the dismissal of the pair only', () async {
      await routeStorage.writeDismissals([
        dismissal('home', 'work', now.toUtc()),
        dismissal('work', 'home', now.toUtc()),
      ]);

      await repository.addRoute(fromZoneId: 'home', toZoneId: 'work');

      expect(await routeStorage.loadDismissals(), [dismissal('work', 'home', now.toUtc())]);
    });

    test('A→B and B→A are both allowed', () async {
      await repository.addRoute(fromZoneId: 'home', toZoneId: 'work');
      await repository.addRoute(fromZoneId: 'work', toZoneId: 'home');

      expect(await routeStorage.load(), hasLength(2));
    });

    group('rejections in order of checks', () {
      Future<void> fillToLimit() async {
        for (var i = 0; i < RouteRules.maxRoutes; i++) {
          await routeStorage.save(
            GeofenceRoute(id: 'x_$i', fromZoneId: 'home', toZoneId: 'work', createdAt: DateTime.utc(2026)),
          );
        }
      }

      test('same zone beats a missing zone', () async {
        await expectLater(
          repository.addRoute(fromZoneId: 'missing', toZoneId: 'missing'),
          throwsA(isA<SameZoneRouteException>()),
        );
      });

      test('missing zone beats a long name', () async {
        await expectLater(
          repository.addRoute(fromZoneId: 'home', toZoneId: 'missing', name: 'a' * 41),
          throwsA(isA<RouteZoneNotFoundException>().having((e) => e.zoneId, 'zoneId', 'missing')),
        );
      });

      test('long name beats the limit', () async {
        await fillToLimit();

        await expectLater(
          repository.addRoute(fromZoneId: 'home', toZoneId: 'gym', name: 'a' * 41),
          throwsA(isA<InvalidRouteNameException>()),
        );
      });

      test('limit beats a duplicate', () async {
        await fillToLimit();

        await expectLater(
          repository.addRoute(fromZoneId: 'home', toZoneId: 'work'),
          throwsA(isA<RouteLimitReachedException>().having((e) => e.max, 'max', 20)),
        );
      });

      test('duplicate pair reports the existing id', () async {
        final existing = await repository.addRoute(fromZoneId: 'home', toZoneId: 'work');

        await expectLater(
          repository.addRoute(fromZoneId: 'home', toZoneId: 'work'),
          throwsA(isA<DuplicateRouteException>().having((e) => e.existingRouteId, 'existingRouteId', existing.id)),
        );
        expect(await routeStorage.load(), hasLength(1));
      });
    });
  });

  group('renameRoute', () {
    test('custom name, then back to automatic', () async {
      final route = await repository.addRoute(fromZoneId: 'home', toZoneId: 'work');

      final renamed = await repository.renameRoute(route.id, ' На работу ');
      expect(renamed.name, 'На работу');
      expect(await routeStorage.load(), [renamed]);

      final reset = await repository.renameRoute(route.id, '');
      expect(reset.name, isNull);
      expect((await routeStorage.load()).single.name, isNull);
      expect((await repository.renameRoute(route.id, null)).name, isNull);
    });

    test('unknown id throws RouteNotFoundException', () async {
      await expectLater(repository.renameRoute('missing', 'x'), throwsA(isA<RouteNotFoundException>()));
    });
  });

  group('removeRoute', () {
    test('removes; unknown id is a no-op', () async {
      final route = await repository.addRoute(fromZoneId: 'home', toZoneId: 'work');

      await repository.removeRoute('missing');
      expect(await repository.routes(), hasLength(1));

      await repository.removeRoute(route.id);
      expect(await repository.routes(), isEmpty);
    });
  });

  group('dismissSuggestion', () {
    test('upserts the pair and drops expired dismissals', () async {
      final old = now.toUtc().subtract(const Duration(days: 30));
      final recent = now.toUtc().subtract(const Duration(days: 1));
      await routeStorage.writeDismissals([
        dismissal('gym', 'home', old),
        dismissal('home', 'work', recent),
        dismissal('work', 'gym', recent),
      ]);

      await repository.dismissSuggestion('home', 'work');

      expect(await repository.dismissals(), [dismissal('work', 'gym', recent), dismissal('home', 'work', now.toUtc())]);
    });
  });
}
