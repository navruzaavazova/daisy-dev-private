import 'geofence_zone.dart';
import 'geofence_zone_exception.dart';

/// Returns the trimmed name. Throws [InvalidZoneNameException] if empty or
/// longer than [GeofenceZone.maxNameLength].
String validateZoneName(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty || trimmed.length > GeofenceZone.maxNameLength) {
    throw const InvalidZoneNameException();
  }
  return trimmed;
}

/// Throws [DuplicateZoneNameException] if any of [zones] has [name]
/// (case-insensitive). Pass zones without the one being renamed.
void checkZoneNameUnique(Iterable<GeofenceZone> zones, String name) {
  final lower = name.toLowerCase();
  if (zones.any((z) => z.name.toLowerCase() == lower)) {
    throw DuplicateZoneNameException(name);
  }
}
