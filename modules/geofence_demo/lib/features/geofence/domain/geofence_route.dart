import 'dart:math';

import 'package:flutter/foundation.dart';

import 'geofence_route_exception.dart';
import 'geofence_zone.dart';

/// App-wide route rules. One transition window for all routes: a per-route
/// window would need its own UI; the JSON can grow such a field later.
abstract final class RouteRules {
  /// Max time between leaving A and entering B. Covers Android event latency
  /// and a city trip, but doesn't glue a morning exit to an evening enter.
  static const window = Duration(minutes: 60);
  static const suggestionLookback = Duration(days: 14);
  static const suggestionMinCount = 3;
  static const maxSuggestions = 3;
  static const dismissFor = Duration(days: 30);
  static const maxRoutes = 20;
  static const maxNameLength = 40;
  static const maxCompletions = 100;
}

/// A named directed link A → B between two zones. A→B and B→A are different
/// routes.
@immutable
class GeofenceRoute {
  const GeofenceRoute({
    required this.id,
    required this.fromZoneId,
    required this.toZoneId,
    this.name,
    required this.createdAt,
  });

  factory GeofenceRoute.fromJson(Map<String, dynamic> json) => GeofenceRoute(
    id: json['id'] as String,
    fromZoneId: json['from'] as String,
    toZoneId: json['to'] as String,
    name: json['name'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  /// `r_<micros36>_<rand36>`, never reused.
  final String id;
  final String fromZoneId;
  final String toZoneId;

  /// Trimmed, 1..[RouteRules.maxNameLength]. `null` means the automatic
  /// «От → До» name built from the current zone names, so it follows zone
  /// renames.
  final String? name;

  /// UTC.
  final DateTime createdAt;

  /// [name] is a nullable setter: `copyWith(name: () => null)` resets it.
  GeofenceRoute copyWith({String? Function()? name}) => GeofenceRoute(
    id: id,
    fromZoneId: fromZoneId,
    toZoneId: toZoneId,
    name: name == null ? this.name : name(),
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'from': fromZoneId,
    'to': toZoneId,
    if (name != null) 'name': name,
    'createdAt': createdAt.toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      other is GeofenceRoute &&
      other.id == id &&
      other.fromZoneId == fromZoneId &&
      other.toZoneId == toZoneId &&
      other.name == name &&
      other.createdAt.isAtSameMomentAs(createdAt);

  @override
  int get hashCode => Object.hash(id, fromZoneId, toZoneId, name, createdAt.microsecondsSinceEpoch);

  @override
  String toString() => 'GeofenceRoute($id, $fromZoneId → $toZoneId, $name)';
}

/// Default route id generator, same scheme as `generateZoneId`.
String generateRouteId({DateTime Function() now = DateTime.now, Random? random}) {
  final rnd = random ?? Random();
  final time = now().microsecondsSinceEpoch.toRadixString(36);
  final salt = rnd.nextInt(1 << 32).toRadixString(36);
  return 'r_${time}_$salt';
}

const _unknownZoneName = 'Неизвестная зона';

/// «Дом → Работа»; a zone missing from [zonesById] is «Неизвестная зона».
String autoRouteName(String fromZoneId, String toZoneId, Map<String, GeofenceZone> zonesById) {
  final from = zonesById[fromZoneId]?.name ?? _unknownZoneName;
  final to = zonesById[toZoneId]?.name ?? _unknownZoneName;
  return '$from → $to';
}

/// Custom name or the automatic one.
String routeDisplayName(GeofenceRoute route, Map<String, GeofenceZone> zonesById) =>
    route.name ?? autoRouteName(route.fromZoneId, route.toZoneId, zonesById);

/// `null`/blank → `null`; longer than [RouteRules.maxNameLength] after trim →
/// [InvalidRouteNameException]; equal to [autoName] → `null` (stays automatic);
/// otherwise the trimmed name.
String? normalizeRouteName(String? name, String autoName) {
  final trimmed = name?.trim() ?? '';
  if (trimmed.isEmpty) return null;
  if (trimmed.length > RouteRules.maxNameLength) {
    throw const InvalidRouteNameException();
  }
  return trimmed == autoName ? null : trimmed;
}

/// The user hid the suggestion for this pair at [dismissedAt].
@immutable
class RouteDismissal {
  const RouteDismissal({required this.fromZoneId, required this.toZoneId, required this.dismissedAt});

  factory RouteDismissal.fromJson(Map<String, dynamic> json) => RouteDismissal(
    fromZoneId: json['from'] as String,
    toZoneId: json['to'] as String,
    dismissedAt: DateTime.parse(json['dismissedAt'] as String),
  );

  final String fromZoneId;
  final String toZoneId;

  /// UTC.
  final DateTime dismissedAt;

  Map<String, dynamic> toJson() => {'from': fromZoneId, 'to': toZoneId, 'dismissedAt': dismissedAt.toIso8601String()};

  @override
  bool operator ==(Object other) =>
      other is RouteDismissal &&
      other.fromZoneId == fromZoneId &&
      other.toZoneId == toZoneId &&
      other.dismissedAt.isAtSameMomentAs(dismissedAt);

  @override
  int get hashCode => Object.hash(fromZoneId, toZoneId, dismissedAt.microsecondsSinceEpoch);

  @override
  String toString() => 'RouteDismissal($fromZoneId → $toZoneId at $dismissedAt)';
}
