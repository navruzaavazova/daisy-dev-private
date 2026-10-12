import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route_exception.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';

void main() {
  final route = GeofenceRoute(
    id: 'r_lq3k9x2a_1f9c0e',
    fromZoneId: 'z_a',
    toZoneId: 'z_b',
    name: 'На работу',
    createdAt: DateTime.utc(2026, 10, 12, 9),
  );

  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  final zones = {'z_a': zone('z_a', 'Дом'), 'z_b': zone('z_b', 'Работа')};

  group('GeofenceRoute', () {
    test('round-trips through JSON with a name', () {
      final json = route.toJson();

      expect(json, {
        'id': 'r_lq3k9x2a_1f9c0e',
        'from': 'z_a',
        'to': 'z_b',
        'name': 'На работу',
        'createdAt': '2026-10-12T09:00:00.000Z',
      });
      expect(GeofenceRoute.fromJson(json), route);
    });

    test('round-trips without a name; no name key', () {
      final auto = route.copyWith(name: () => null);
      final json = auto.toJson();

      expect(json.containsKey('name'), isFalse);
      expect(GeofenceRoute.fromJson(json), auto);
      expect(GeofenceRoute.fromJson(json).name, isNull);
    });

    test('corrupted JSON throws', () {
      final json = route.toJson()..remove('from');

      expect(() => GeofenceRoute.fromJson(json), throwsA(anything));
      expect(() => GeofenceRoute.fromJson({...route.toJson(), 'createdAt': 'x'}), throwsA(anything));
    });

    test('copyWith keeps the name unless a setter is given', () {
      expect(route.copyWith().name, 'На работу');
      expect(route.copyWith(name: () => 'Офис').name, 'Офис');
      expect(route.copyWith(name: () => 'Офис').id, route.id);
    });
  });

  group('generateRouteId', () {
    test('1000 ids are unique and well-formed', () {
      final ids = {for (var i = 0; i < 1000; i++) generateRouteId()};

      expect(ids, hasLength(1000));
      for (final id in ids) {
        expect(id, matches(RegExp(r'^r_[a-z0-9]+_[a-z0-9]+$')));
      }
    });

    test('is deterministic with injected clock and random', () {
      String gen() => generateRouteId(now: () => DateTime.utc(2026, 10, 12), random: Random(7));

      expect(gen(), gen());
    });
  });

  group('names', () {
    test('autoRouteName uses current zone names', () {
      expect(autoRouteName('z_a', 'z_b', zones), 'Дом → Работа');
    });

    test('autoRouteName with an unknown zone', () {
      expect(autoRouteName('z_a', 'z_x', zones), 'Дом → Неизвестная зона');
      expect(autoRouteName('z_x', 'z_y', const {}), 'Неизвестная зона → Неизвестная зона');
    });

    test('routeDisplayName prefers the custom name', () {
      expect(routeDisplayName(route, zones), 'На работу');
      expect(routeDisplayName(route.copyWith(name: () => null), zones), 'Дом → Работа');
    });

    test('normalizeRouteName', () {
      const auto = 'Дом → Работа';

      expect(normalizeRouteName(null, auto), isNull);
      expect(normalizeRouteName('  ', auto), isNull);
      expect(normalizeRouteName('  Офис ', auto), 'Офис');
      expect(normalizeRouteName('a' * 40, auto), 'a' * 40);
      expect(() => normalizeRouteName('a' * 41, auto), throwsA(isA<InvalidRouteNameException>()));
      expect(normalizeRouteName(' Дом → Работа ', auto), isNull);
    });
  });

  test('RouteDismissal round-trips through JSON', () {
    final dismissal = RouteDismissal(fromZoneId: 'z_a', toZoneId: 'z_b', dismissedAt: DateTime.utc(2026, 10, 12, 9));
    final json = dismissal.toJson();

    expect(json, {'from': 'z_a', 'to': 'z_b', 'dismissedAt': '2026-10-12T09:00:00.000Z'});
    expect(RouteDismissal.fromJson(json), dismissal);
  });

  test('equality compares moments, not time zones', () {
    final local = GeofenceRoute(
      id: route.id,
      fromZoneId: route.fromZoneId,
      toZoneId: route.toZoneId,
      name: route.name,
      createdAt: route.createdAt.toLocal(),
    );
    final dismissal = RouteDismissal(fromZoneId: 'z_a', toZoneId: 'z_b', dismissedAt: DateTime.utc(2026, 10, 12, 9));
    final localDismissal = RouteDismissal(
      fromZoneId: 'z_a',
      toZoneId: 'z_b',
      dismissedAt: DateTime.utc(2026, 10, 12, 9).toLocal(),
    );

    expect(local, route);
    expect(local.hashCode, route.hashCode);
    expect(localDismissal, dismissal);
    expect(localDismissal.hashCode, dismissal.hashCode);
  });
}
