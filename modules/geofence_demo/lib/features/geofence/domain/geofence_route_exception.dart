/// Domain errors of route management. The UI maps them via `routeErrorText`.
sealed class GeofenceRouteException implements Exception {
  const GeofenceRouteException();
}

/// Start and end of a route are the same zone.
final class SameZoneRouteException extends GeofenceRouteException {
  const SameZoneRouteException();

  @override
  String toString() => 'SameZoneRouteException()';
}

/// A route with the same (from, to) pair already exists.
final class DuplicateRouteException extends GeofenceRouteException {
  const DuplicateRouteException(this.existingRouteId);

  final String existingRouteId;

  @override
  String toString() => 'DuplicateRouteException($existingRouteId)';
}

final class RouteZoneNotFoundException extends GeofenceRouteException {
  const RouteZoneNotFoundException(this.zoneId);

  final String zoneId;

  @override
  String toString() => 'RouteZoneNotFoundException($zoneId)';
}

final class RouteLimitReachedException extends GeofenceRouteException {
  const RouteLimitReachedException(this.max);

  final int max;

  @override
  String toString() => 'RouteLimitReachedException(max: $max)';
}

/// Name is longer than `RouteRules.maxNameLength` after trim.
final class InvalidRouteNameException extends GeofenceRouteException {
  const InvalidRouteNameException();

  @override
  String toString() => 'InvalidRouteNameException()';
}

final class RouteNotFoundException extends GeofenceRouteException {
  const RouteNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'RouteNotFoundException($id)';
}
