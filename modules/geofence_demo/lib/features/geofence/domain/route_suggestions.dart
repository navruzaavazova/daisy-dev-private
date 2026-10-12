import 'package:flutter/foundation.dart';

import 'geofence_log_entry.dart';
import 'geofence_route.dart';
import 'geofence_zone.dart';
import 'route_transitions.dart';

/// «You often go A → B, create a route?»
@immutable
class RouteSuggestion {
  const RouteSuggestion({
    required this.fromZoneId,
    required this.toZoneId,
    required this.count,
    required this.lastAt,
    required this.typicalDuration,
  });

  final String fromZoneId;
  final String toZoneId;

  /// Transitions within the lookback.
  final int count;

  /// The latest `completedAt`.
  final DateTime lastAt;

  /// Median; the lower one for an even count.
  final Duration typicalDuration;

  @override
  bool operator ==(Object other) =>
      other is RouteSuggestion &&
      other.fromZoneId == fromZoneId &&
      other.toZoneId == toZoneId &&
      other.count == count &&
      other.lastAt.isAtSameMomentAs(lastAt) &&
      other.typicalDuration == typicalDuration;

  @override
  int get hashCode => Object.hash(fromZoneId, toZoneId, count, lastAt.microsecondsSinceEpoch, typicalDuration);

  @override
  String toString() => 'RouteSuggestion($fromZoneId → $toZoneId, $count, $typicalDuration)';
}

/// Frequent transitions that are not routes yet. Never creates anything.
///
/// A pair is dropped if a zone is gone, the route exists, the suggestion was
/// hidden less than [dismissFor] ago, or it happened fewer than [minCount]
/// times within [lookback]. Sorted by count, then by the latest transition;
/// at most [max].
List<RouteSuggestion> suggestRoutes({
  required Iterable<GeofenceLogEntry> log,
  required Iterable<GeofenceZone> zones,
  required Iterable<GeofenceRoute> routes,
  required Iterable<RouteDismissal> dismissals,
  required DateTime now,
  Duration window = RouteRules.window,
  Duration lookback = RouteRules.suggestionLookback,
  int minCount = RouteRules.suggestionMinCount,
  Duration dismissFor = RouteRules.dismissFor,
  int max = RouteRules.maxSuggestions,
}) {
  final since = now.subtract(lookback);
  final byPair = <(String, String), List<ZoneTransition>>{};
  for (final t in detectTransitions(log, window: window)) {
    if (t.completedAt.isBefore(since)) continue;
    (byPair[(t.fromZoneId, t.toZoneId)] ??= []).add(t);
  }

  final zoneIds = {for (final z in zones) z.id};
  final routePairs = {for (final r in routes) (r.fromZoneId, r.toZoneId)};
  final hiddenPairs = {
    for (final d in dismissals)
      if (now.difference(d.dismissedAt) < dismissFor) (d.fromZoneId, d.toZoneId),
  };

  final suggestions = <RouteSuggestion>[];
  for (final MapEntry(key: pair, value: transitions) in byPair.entries) {
    final (from, to) = pair;
    if (!zoneIds.contains(from) || !zoneIds.contains(to)) continue;
    if (routePairs.contains(pair) || hiddenPairs.contains(pair)) continue;
    if (transitions.length < minCount) continue;

    final durations = [for (final t in transitions) t.duration]..sort();
    suggestions.add(
      RouteSuggestion(
        fromZoneId: from,
        toZoneId: to,
        count: transitions.length,
        // Transitions are sorted by completedAt ascending.
        lastAt: transitions.last.completedAt,
        typicalDuration: durations[(durations.length - 1) ~/ 2],
      ),
    );
  }

  suggestions.sort((a, b) {
    final byCount = b.count.compareTo(a.count);
    if (byCount != 0) return byCount;
    return b.lastAt.compareTo(a.lastAt);
  });
  return suggestions.take(max).toList();
}
