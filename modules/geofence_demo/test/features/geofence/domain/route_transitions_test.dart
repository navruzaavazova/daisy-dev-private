import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/route_transitions.dart';

final t0 = DateTime.utc(2026, 10, 12, 8);

DateTime at(int minutes) => t0.add(Duration(minutes: minutes));

const enter = GeofenceLogType.enter;
const exit = GeofenceLogType.exit;

GeofenceLogEntry ev(GeofenceLogType type, String? zoneId, int minutes, {String? zoneName}) =>
    GeofenceLogEntry(type: type, timestamp: at(minutes), zoneId: zoneId, zoneName: zoneName);

/// (from, to, departed, arrived, completed) in minutes.
typedef Simple = (String, String, int, int, int);

Simple _simple(ZoneTransition t) => (
  t.fromZoneId,
  t.toZoneId,
  t.departedAt.difference(t0).inMinutes,
  t.arrivedAt.difference(t0).inMinutes,
  t.completedAt.difference(t0).inMinutes,
);

List<Simple> detect(List<GeofenceLogEntry> log, {Duration? window}) => [
  for (final t in window == null ? detectTransitions(log) : detectTransitions(log, window: window)) _simple(t),
];

GeofenceZone zone(String id, String name) =>
    GeofenceZone(id: id, name: name, latitude: 41.3, longitude: 69.2, radiusMeters: 150, createdAt: DateTime.utc(2026));

GeofenceRoute route(String id, String from, String to, {String? name}) =>
    GeofenceRoute(id: id, fromZoneId: from, toZoneId: to, name: name, createdAt: DateTime.utc(2026));

void main() {
  group('detectTransitions: sequence table', () {
    test('#1 exit A, enter B within window', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(enter, 'B', 20)]);

      expect(result.map(_simple), [('A', 'B', 0, 20, 20)]);
      expect(result.single.duration, const Duration(minutes: 20));
    });

    test('#2 outside the window', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'B', 61)]), isEmpty);
    });

    test('#3 window boundary is inclusive', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(enter, 'B', 60)]);

      expect(result.map(_simple), [('A', 'B', 0, 60, 60)]);
      expect(result.single.duration, const Duration(minutes: 60));
    });

    test('#4 return to A is not A→A', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'A', 10)]), isEmpty);
    });

    test('#5 return cancels the first departure', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(enter, 'A', 10), ev(exit, 'A', 15), ev(enter, 'B', 30)]);

      expect(result.map(_simple), [('A', 'B', 15, 30, 30)]);
      expect(result.single.duration, const Duration(minutes: 15));
    });

    test('#6 intermediate zone does not break A→B', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(enter, 'C', 10), ev(exit, 'C', 20), ev(enter, 'B', 40)]);

      expect(result.map(_simple), [('A', 'C', 0, 10, 10), ('A', 'B', 0, 40, 40), ('C', 'B', 20, 40, 40)]);
      expect(result.map((t) => t.duration.inMinutes), [10, 40, 20]);
    });

    test('#7 re-entering B counts once', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'B', 20), ev(exit, 'B', 25), ev(enter, 'B', 30)]), [
        ('A', 'B', 0, 20, 20),
      ]);
    });

    test('#8 there and back', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(enter, 'B', 20), ev(exit, 'B', 30), ev(enter, 'A', 50)]);

      expect(result.map(_simple), [('A', 'B', 0, 20, 20), ('B', 'A', 30, 50, 50)]);
      expect(result.map((t) => t.duration.inMinutes), [20, 20]);
    });

    test('#9 overlap: B entered while in A, then A exited', () {
      final result = detectTransitions([ev(enter, 'A', 0), ev(enter, 'B', 10), ev(exit, 'A', 15)]);

      expect(result.map(_simple), [('A', 'B', 15, 10, 15)]);
      expect(result.single.duration, Duration.zero);
    });

    test('#10 overlap then lingering at B counts once', () {
      expect(
        detect([ev(enter, 'A', 0), ev(enter, 'B', 10), ev(exit, 'A', 15), ev(exit, 'B', 20), ev(enter, 'B', 25)]),
        [('A', 'B', 15, 10, 15)],
      );
    });

    test('#11 nesting is not a transition', () {
      expect(detect([ev(enter, 'D', 0), ev(enter, 'H', 5), ev(exit, 'H', 30)]), isEmpty);
    });

    test('#12 nesting, then both exited and W entered', () {
      final result = detectTransitions([
        ev(enter, 'D', 0),
        ev(enter, 'H', 5),
        ev(exit, 'H', 30),
        ev(exit, 'D', 40),
        ev(enter, 'W', 50),
      ]);

      expect(result.map(_simple), [('D', 'W', 40, 50, 50), ('H', 'W', 30, 50, 50)]);
      expect(result.map((t) => t.duration.inMinutes), [10, 20]);
    });

    test('#13 two departures, one arrival', () {
      expect(detect([ev(exit, 'A', 0), ev(exit, 'C', 5), ev(enter, 'B', 20)]), [
        ('A', 'B', 0, 20, 20),
        ('C', 'B', 5, 20, 20),
      ]);
    });

    test('#14 overlap older than the window', () {
      expect(detect([ev(enter, 'A', 0), ev(enter, 'B', 10), ev(exit, 'A', 100)]), isEmpty);
    });

    test('#15 same timestamp: exit sorts before enter', () {
      final result = detectTransitions([ev(enter, 'B', 0), ev(exit, 'A', 0)]);

      expect(result.map(_simple), [('A', 'B', 0, 0, 0)]);
      expect(result.single.duration, Duration.zero);
    });

    test('#16 log out of order', () {
      expect(detect([ev(enter, 'B', 20), ev(exit, 'A', 0)]), [('A', 'B', 0, 20, 20)]);
    });

    test('#17 zone-less exit is skipped', () {
      expect(detect([ev(exit, null, 0), ev(enter, 'B', 10)]), isEmpty);
    });

    test('#18 repeated exit replaces the departure', () {
      final result = detectTransitions([ev(exit, 'A', 0), ev(exit, 'A', 5), ev(enter, 'B', 20)]);

      expect(result.map(_simple), [('A', 'B', 5, 20, 20)]);
      expect(result.single.duration, const Duration(minutes: 15));
    });

    test('#23 late duplicate exit keeps reached zones', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'B', 20), ev(exit, 'A', 45), ev(exit, 'B', 50), ev(enter, 'B', 55)]), [
        ('A', 'B', 0, 20, 20),
      ]);
    });

    test('#23 does not affect a new target after the duplicate exit', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'B', 20), ev(exit, 'A', 45), ev(enter, 'C', 55)]), [
        ('A', 'B', 0, 20, 20),
        ('A', 'C', 45, 55, 55),
      ]);
    });

    test('#19 enter without history', () {
      expect(detect([ev(enter, 'B', 0)]), isEmpty);
    });

    test('#20 deleted zone still yields a transition', () {
      expect(detect([ev(exit, 'X', 0), ev(enter, 'B', 10)]), [('X', 'B', 0, 10, 10)]);
    });

    test('#21 rename between events does not matter', () {
      expect(
        detect([
          ev(exit, 'A', 0, zoneName: 'Дом'),
          ev(enter, 'B', 20, zoneName: 'Работа'),
          ev(exit, 'B', 30, zoneName: 'Офис'),
          ev(enter, 'A', 50, zoneName: 'Квартира'),
        ]),
        [('A', 'B', 0, 20, 20), ('B', 'A', 30, 50, 50)],
      );
    });

    test('#22 clock jump: enter B@10 sorts before exit A@50', () {
      expect(detect([ev(exit, 'A', 50), ev(enter, 'B', 10)]), isEmpty);
    });
  });

  group('detectTransitions', () {
    test('result is sorted by completedAt', () {
      final result = detectTransitions([
        ev(exit, 'A', 0),
        ev(enter, 'B', 20),
        ev(exit, 'B', 30),
        ev(enter, 'C', 40),
        ev(exit, 'C', 45),
        ev(enter, 'A', 70),
      ]);

      final times = result.map((t) => t.completedAt).toList();
      expect(times, [...times]..sort());
      expect(result, hasLength(5));
    });

    test('empty log', () {
      expect(detectTransitions(const []), isEmpty);
    });

    test('custom window', () {
      expect(detect([ev(exit, 'A', 0), ev(enter, 'B', 15)], window: const Duration(minutes: 10)), isEmpty);
    });

    test('shuffled input gives the same result', () {
      final log = [
        ev(exit, 'A', 0),
        ev(enter, 'C', 10),
        ev(exit, 'C', 20),
        ev(enter, 'B', 40),
        ev(exit, 'B', 50),
        ev(enter, 'A', 70),
        ev(enter, 'D', 70),
        ev(exit, null, 75),
      ];
      final expected = detectTransitions(log);
      final shuffled = [...log]..shuffle(Random(1));

      expect(detectTransitions(shuffled), expected);
      expect(expected, isNotEmpty);
    });
  });

  group('findRouteCompletions', () {
    final zones = {'A': zone('A', 'Дом'), 'B': zone('B', 'Работа')};
    final log = [ev(exit, 'A', 0), ev(enter, 'B', 20), ev(exit, 'B', 30), ev(enter, 'A', 50)];

    test('only transitions completed at `at`', () {
      final atArrival = findRouteCompletions(routes: [route('r1', 'A', 'B')], log: log, at: at(20), zonesById: zones);
      final later = findRouteCompletions(routes: [route('r1', 'A', 'B')], log: log, at: at(50), zonesById: zones);

      expect(atArrival.single.routeId, 'r1');
      expect(atArrival.single.departedAt, at(0));
      expect(atArrival.single.arrivedAt, at(20));
      expect(atArrival.single.duration, const Duration(minutes: 20));
      expect(later, isEmpty);
    });

    test('pair without a route gives nothing', () {
      expect(findRouteCompletions(routes: [route('r1', 'A', 'C')], log: log, at: at(20), zonesById: zones), isEmpty);
    });

    test('direction matters', () {
      final routes = [route('r2', 'B', 'A')];

      expect(findRouteCompletions(routes: routes, log: log, at: at(20), zonesById: zones), isEmpty);
      expect(findRouteCompletions(routes: routes, log: log, at: at(50), zonesById: zones).single.routeId, 'r2');
    });

    test('name snapshot: custom, automatic, unknown', () {
      String? name(GeofenceRoute r, Map<String, GeofenceZone> z) =>
          findRouteCompletions(routes: [r], log: log, at: at(20), zonesById: z).single.routeName;

      expect(name(route('r1', 'A', 'B', name: 'На работу'), {}), 'На работу');
      expect(name(route('r1', 'A', 'B'), zones), 'Дом → Работа');
      expect(name(route('r1', 'A', 'B'), {'A': zones['A']!}), isNull);
    });

    test('overlap completes on exit', () {
      final result = findRouteCompletions(
        routes: [route('r1', 'A', 'B')],
        log: [ev(enter, 'A', 0), ev(enter, 'B', 10), ev(exit, 'A', 15)],
        at: at(15),
        zonesById: zones,
      );

      expect(result.single.departedAt, at(15));
      expect(result.single.arrivedAt, at(10));
      expect(result.single.duration, Duration.zero);
    });

    test('two routes completed at once', () {
      final result = findRouteCompletions(
        routes: [route('r1', 'A', 'B'), route('r2', 'C', 'B')],
        log: [ev(exit, 'A', 0), ev(exit, 'C', 5), ev(enter, 'B', 20)],
        at: at(20),
        zonesById: zones,
      );

      expect(result.map((c) => c.routeId), ['r1', 'r2']);
    });

    test('local `at` matches the same UTC moment', () {
      final result = findRouteCompletions(
        routes: [route('r1', 'A', 'B')],
        log: log,
        at: at(20).toLocal(),
        zonesById: zones,
      );

      expect(result, hasLength(1));
    });
  });
}
