import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/route_suggestions.dart';

final t0 = DateTime.utc(2026, 10, 12, 8);

DateTime at(int minutes) => t0.add(Duration(minutes: minutes));

GeofenceLogEntry ev(GeofenceLogType type, String? zoneId, int minutes) =>
    GeofenceLogEntry(type: type, timestamp: at(minutes), zoneId: zoneId);

GeofenceZone zone(String id) => GeofenceZone(
  id: id,
  name: 'Зона $id',
  latitude: 41.3,
  longitude: 69.2,
  radiusMeters: 150,
  createdAt: DateTime.utc(2026),
);

/// One trip [from] → [to] departing at [start] minutes, taking [duration].
List<GeofenceLogEntry> trip(String from, String to, int start, {int duration = 20}) => [
  ev(GeofenceLogType.exit, from, start),
  ev(GeofenceLogType.enter, to, start + duration),
];

void main() {
  final zones = [zone('A'), zone('B'), zone('C')];
  // "Now" is a day after t0.
  final now = at(24 * 60);

  List<RouteSuggestion> suggest(
    List<GeofenceLogEntry> log, {
    List<GeofenceZone>? zonesOverride,
    List<GeofenceRoute> routes = const [],
    List<RouteDismissal> dismissals = const [],
    DateTime? nowOverride,
  }) => suggestRoutes(
    log: log,
    zones: zonesOverride ?? zones,
    routes: routes,
    dismissals: dismissals,
    now: nowOverride ?? now,
  );

  GeofenceRoute route(String from, String to) =>
      GeofenceRoute(id: 'r_$from$to', fromZoneId: from, toZoneId: to, createdAt: DateTime.utc(2026));

  final threeAB = [
    ...trip('A', 'B', 0, duration: 10),
    ...trip('A', 'B', 120, duration: 40),
    ...trip('A', 'B', 240, duration: 20),
  ];

  test('3 transitions make a suggestion with count, lastAt, median', () {
    final result = suggest(threeAB);

    expect(result, [
      RouteSuggestion(
        fromZoneId: 'A',
        toZoneId: 'B',
        count: 3,
        lastAt: at(260),
        typicalDuration: const Duration(minutes: 20),
      ),
    ]);
  });

  test('lower median for an even count', () {
    final result = suggest([...threeAB, ...trip('A', 'B', 360, duration: 30)]);

    // 10, 20, 30, 40 → 20.
    expect(result.single.typicalDuration, const Duration(minutes: 20));
    expect(result.single.count, 4);
  });

  test('2 transitions are not enough', () {
    expect(suggest(threeAB.sublist(0, 4)), isEmpty);
  });

  test('a transition older than 14 days does not count', () {
    // The first transition completes at 10 min.
    final boundary = suggest(threeAB, nowOverride: at(10).add(const Duration(days: 14)));
    final tooLate = suggest(threeAB, nowOverride: at(11).add(const Duration(days: 14)));

    expect(boundary, hasLength(1));
    expect(tooLate, isEmpty);
  });

  test('existing route hides it; reverse route does not', () {
    expect(suggest(threeAB, routes: [route('A', 'B')]), isEmpty);
    expect(suggest(threeAB, routes: [route('B', 'A')]), hasLength(1));
  });

  test('deleted zone hides it', () {
    expect(suggest(threeAB, zonesOverride: [zone('A'), zone('C')]), isEmpty);
  });

  test('dismissal: 29 days hides, 31 days + fresh transitions shows', () {
    RouteDismissal dismissedDaysAgo(int days) => RouteDismissal(
      fromZoneId: 'A',
      toZoneId: 'B',
      dismissedAt: now.subtract(Duration(days: days)),
    );

    expect(suggest(threeAB, dismissals: [dismissedDaysAgo(29)]), isEmpty);
    expect(suggest(threeAB, dismissals: [dismissedDaysAgo(31)]), hasLength(1));
  });

  test('dismissal of another pair does not matter', () {
    final dismissal = RouteDismissal(fromZoneId: 'B', toZoneId: 'A', dismissedAt: now);

    expect(suggest(threeAB, dismissals: [dismissal]), hasLength(1));
  });

  test('sorted by count, then by lastAt; at most 3', () {
    final log = [
      // B→C: 3 times, latest at 1000+.
      for (var i = 0; i < 3; i++) ...trip('B', 'C', 1000 + i * 100),
      // A→B: 4 times.
      for (var i = 0; i < 4; i++) ...trip('A', 'B', i * 100),
      // C→A: 3 times, earlier than B→C.
      for (var i = 0; i < 3; i++) ...trip('C', 'A', 500 + i * 100),
      // A→C: 3 times, the earliest.
      for (var i = 0; i < 3; i++) ...trip('A', 'C', -1000 + i * 100),
    ];

    final result = suggest(log);

    expect(result.map((s) => '${s.fromZoneId}${s.toZoneId}'), ['AB', 'BC', 'CA']);
    expect(result.first.count, 4);
  });

  test('legacy entries do not interfere', () {
    final log = [...threeAB, ev(GeofenceLogType.enter, null, 5), ev(GeofenceLogType.exit, null, 125)];

    expect(suggest(log).single.count, 3);
  });
}
