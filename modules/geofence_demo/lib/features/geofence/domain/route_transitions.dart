import 'package:flutter/foundation.dart';

import 'geofence_log_entry.dart';
import 'geofence_route.dart';
import 'geofence_zone.dart';
import 'route_completion.dart';

/// Exit of zone A followed by enter of zone B within the window.
@immutable
class ZoneTransition {
  const ZoneTransition({
    required this.fromZoneId,
    required this.toZoneId,
    required this.departedAt,
    required this.arrivedAt,
    required this.completedAt,
  });

  final String fromZoneId;
  final String toZoneId;

  /// Exit of A.
  final DateTime departedAt;

  /// Enter of B. Earlier than [departedAt] for overlapping zones.
  final DateTime arrivedAt;

  /// When the transition became known: the later of the two events.
  final DateTime completedAt;

  /// Never negative.
  Duration get duration {
    final d = arrivedAt.difference(departedAt);
    return d.isNegative ? Duration.zero : d;
  }

  @override
  bool operator ==(Object other) =>
      other is ZoneTransition &&
      other.fromZoneId == fromZoneId &&
      other.toZoneId == toZoneId &&
      other.departedAt.isAtSameMomentAs(departedAt) &&
      other.arrivedAt.isAtSameMomentAs(arrivedAt) &&
      other.completedAt.isAtSameMomentAs(completedAt);

  @override
  int get hashCode => Object.hash(
    fromZoneId,
    toZoneId,
    departedAt.microsecondsSinceEpoch,
    arrivedAt.microsecondsSinceEpoch,
    completedAt.microsecondsSinceEpoch,
  );

  @override
  String toString() =>
      'ZoneTransition($fromZoneId → $toZoneId, departed $departedAt, '
      'arrived $arrivedAt, completed $completedAt)';
}

/// The latest exit of a zone the user hasn't returned to yet.
class _Departure {
  _Departure(this.at);

  final DateTime at;

  /// Zones already counted for this departure: one per target zone.
  final reached = <String>{};
}

/// Finds A→B transitions in [log] (any order). The result is sorted by
/// `completedAt` ascending (ties: from, then to zone id).
///
/// Rules:
/// - A→B is the latest exit of A without a return to A, followed by an
///   enter of B within [window]. A zone C in between doesn't break it.
/// - One departure from A counts for each B at most once, so lingering at
///   the border of B doesn't duplicate the transition. A repeated exit of A
///   without a return to A (a late duplicate event) moves the departure time
///   but keeps the zones already reached.
/// - Overlap: B entered while still in A, then A exited, is A→B with zero
///   duration. Nesting (B entered before A) is not a transition.
/// - Entries without a zone (legacy) are skipped.
List<ZoneTransition> detectTransitions(Iterable<GeofenceLogEntry> log, {Duration window = RouteRules.window}) {
  final events = log.where((e) => e.zoneId != null).toList()
    ..sort((a, b) {
      final byTime = a.timestamp.compareTo(b.timestamp);
      if (byTime != 0) return byTime;
      // Exit first: a simultaneous exit A + enter B is A→B.
      final byType = _typeOrder(a.type) - _typeOrder(b.type);
      if (byType != 0) return byType;
      return a.zoneId!.compareTo(b.zoneId!);
    });

  final inside = <String, DateTime>{};
  final departures = <String, _Departure>{};
  final out = <ZoneTransition>[];

  for (final e in events) {
    final zoneId = e.zoneId!;
    final t = e.timestamp;
    departures.removeWhere((_, d) => t.difference(d.at) > window);

    switch (e.type) {
      case GeofenceLogType.enter:
        // Came back: no A→A, the departure is cancelled.
        departures.remove(zoneId);
        for (final MapEntry(key: from, value: d) in departures.entries) {
          if (!d.reached.add(zoneId)) continue;
          out.add(ZoneTransition(fromZoneId: from, toZoneId: zoneId, departedAt: d.at, arrivedAt: t, completedAt: t));
        }
        inside[zoneId] = t;
      case GeofenceLogType.exit:
        final enteredAt = inside.remove(zoneId);
        // No return to A since the previous exit: same trip, keep what it has
        // already reached.
        final departure = _Departure(t)..reached.addAll(departures[zoneId]?.reached ?? const {});
        if (enteredAt != null) {
          // Overlap: B entered while being in A (not before, that's nesting).
          for (final MapEntry(key: to, value: tB) in inside.entries) {
            if (tB.isAfter(enteredAt) && t.difference(tB) <= window) {
              out.add(ZoneTransition(fromZoneId: zoneId, toZoneId: to, departedAt: t, arrivedAt: tB, completedAt: t));
              departure.reached.add(to);
            }
          }
        }
        // A repeated exit without an enter replaces the departure time.
        departures[zoneId] = departure;
    }
  }

  out.sort((a, b) {
    final byTime = a.completedAt.compareTo(b.completedAt);
    if (byTime != 0) return byTime;
    final byFrom = a.fromZoneId.compareTo(b.fromZoneId);
    if (byFrom != 0) return byFrom;
    return a.toZoneId.compareTo(b.toZoneId);
  });
  return out;
}

int _typeOrder(GeofenceLogType type) => switch (type) {
  GeofenceLogType.exit => 0,
  GeofenceLogType.enter => 1,
};

/// Routes completed exactly at [at] (the current callback invocation).
/// Earlier transitions are ignored: they were reported back then.
///
/// The name snapshot: custom name, else the automatic one if both zones are
/// known, else `null`.
List<RouteCompletion> findRouteCompletions({
  required List<GeofenceRoute> routes,
  required Iterable<GeofenceLogEntry> log,
  required DateTime at,
  required Map<String, GeofenceZone> zonesById,
  Duration window = RouteRules.window,
}) {
  if (routes.isEmpty) return const [];
  final pairs = {for (final r in routes) (r.fromZoneId, r.toZoneId): r};
  return [
    for (final t in detectTransitions(log, window: window))
      if (t.completedAt.isAtSameMomentAs(at))
        if (pairs[(t.fromZoneId, t.toZoneId)] case final route?)
          RouteCompletion(
            routeId: route.id,
            routeName: _nameSnapshot(route, zonesById),
            fromZoneId: t.fromZoneId,
            toZoneId: t.toZoneId,
            departedAt: t.departedAt,
            arrivedAt: t.arrivedAt,
          ),
  ];
}

String? _nameSnapshot(GeofenceRoute route, Map<String, GeofenceZone> zones) {
  if (route.name case final name?) return name;
  if (!zones.containsKey(route.fromZoneId) || !zones.containsKey(route.toZoneId)) {
    return null;
  }
  return autoRouteName(route.fromZoneId, route.toZoneId, zones);
}
