/// Domain errors of zone management. The controller maps them to UI texts.
sealed class GeofenceZoneException implements Exception {
  const GeofenceZoneException();
}

final class ZoneLimitReachedException extends GeofenceZoneException {
  const ZoneLimitReachedException(this.max);

  final int max;

  @override
  String toString() => 'ZoneLimitReachedException(max: $max)';
}

/// Name is empty after trim or longer than `GeofenceZone.maxNameLength`.
final class InvalidZoneNameException extends GeofenceZoneException {
  const InvalidZoneNameException();

  @override
  String toString() => 'InvalidZoneNameException()';
}

/// Another zone already has this name (case-insensitive).
final class DuplicateZoneNameException extends GeofenceZoneException {
  const DuplicateZoneNameException(this.name);

  final String name;

  @override
  String toString() => 'DuplicateZoneNameException($name)';
}

final class InvalidZoneRadiusException extends GeofenceZoneException {
  const InvalidZoneRadiusException(this.radiusMeters);

  final double radiusMeters;

  @override
  String toString() => 'InvalidZoneRadiusException($radiusMeters)';
}

/// Latitude outside [-90, 90] or longitude outside [-180, 180].
final class InvalidZoneLocationException extends GeofenceZoneException {
  const InvalidZoneLocationException();

  @override
  String toString() => 'InvalidZoneLocationException()';
}

final class ZoneNotFoundException extends GeofenceZoneException {
  const ZoneNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'ZoneNotFoundException($id)';
}
