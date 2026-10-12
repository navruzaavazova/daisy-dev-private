import 'package:flutter/foundation.dart';

/// A route passed once: exit of A, then enter of B within the window.
@immutable
class RouteCompletion {
  const RouteCompletion({
    required this.routeId,
    this.routeName,
    required this.fromZoneId,
    required this.toZoneId,
    required this.departedAt,
    required this.arrivedAt,
  });

  factory RouteCompletion.fromJson(Map<String, dynamic> json) => RouteCompletion(
    routeId: json['routeId'] as String,
    routeName: json['routeName'] as String?,
    fromZoneId: json['from'] as String,
    toZoneId: json['to'] as String,
    departedAt: DateTime.parse(json['departedAt'] as String),
    arrivedAt: DateTime.parse(json['arrivedAt'] as String),
  );

  final String routeId;

  /// Snapshot of the display name at completion time, like zone names in the
  /// log. `null` if the route has no custom name and zone names were unknown.
  final String? routeName;
  final String fromZoneId;
  final String toZoneId;

  /// Exit of A.
  final DateTime departedAt;

  /// Enter of B. Earlier than [departedAt] for overlapping zones.
  final DateTime arrivedAt;

  /// Never negative: overlapping zones count as zero.
  Duration get duration {
    final d = arrivedAt.difference(departedAt);
    return d.isNegative ? Duration.zero : d;
  }

  Map<String, dynamic> toJson() => {
    'routeId': routeId,
    if (routeName != null) 'routeName': routeName,
    'from': fromZoneId,
    'to': toZoneId,
    'departedAt': departedAt.toIso8601String(),
    'arrivedAt': arrivedAt.toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      other is RouteCompletion &&
      other.routeId == routeId &&
      other.routeName == routeName &&
      other.fromZoneId == fromZoneId &&
      other.toZoneId == toZoneId &&
      other.departedAt.isAtSameMomentAs(departedAt) &&
      other.arrivedAt.isAtSameMomentAs(arrivedAt);

  @override
  int get hashCode => Object.hash(
    routeId,
    routeName,
    fromZoneId,
    toZoneId,
    departedAt.microsecondsSinceEpoch,
    arrivedAt.microsecondsSinceEpoch,
  );

  @override
  String toString() =>
      'RouteCompletion($routeId, $fromZoneId → $toZoneId, '
      '$departedAt → $arrivedAt)';
}
