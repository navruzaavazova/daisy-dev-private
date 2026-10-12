import 'dart:math';

/// A named circular zone the user tracks.
///
/// [id] is also the native geofence id, so it must stay stable for the whole
/// life of the zone (rename keeps it) and is never reused.
class GeofenceZone {
  const GeofenceZone({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
    required this.createdAt,
  });

  factory GeofenceZone.fromJson(Map<String, dynamic> json) => GeofenceZone(
    id: json['id'] as String,
    name: json['name'] as String,
    latitude: (json['lat'] as num).toDouble(),
    longitude: (json['lon'] as num).toDouble(),
    radiusMeters: (json['radius'] as num).toDouble(),
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  static const minRadiusMeters = 100.0;
  static const maxRadiusMeters = 300.0;
  static const maxNameLength = 40;

  /// Id of the single zone registered by builds before multi-zone support.
  static const legacyId = 'demo_zone';
  static const defaultName = 'Моя зона';

  final String id;

  /// Trimmed, 1..[maxNameLength] characters.
  final String name;
  final double latitude;
  final double longitude;
  final double radiusMeters;

  /// UTC.
  final DateTime createdAt;

  GeofenceZone copyWith({String? name}) => GeofenceZone(
    id: id,
    name: name ?? this.name,
    latitude: latitude,
    longitude: longitude,
    radiusMeters: radiusMeters,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'lat': latitude,
    'lon': longitude,
    'radius': radiusMeters,
    'createdAt': createdAt.toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      other is GeofenceZone &&
      other.id == id &&
      other.name == name &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.radiusMeters == radiusMeters &&
      other.createdAt == createdAt;

  @override
  int get hashCode => Object.hash(id, name, latitude, longitude, radiusMeters, createdAt);

  @override
  String toString() => 'GeofenceZone($id, $name, $latitude, $longitude, ${radiusMeters}m)';
}

/// Default zone id generator: `z_<micros base36>_<random base36>`.
///
/// Only `[a-z0-9_]` and well under 40 chars, so it's valid both as an Android
/// geofence requestId and an iOS `CLRegion.identifier`. The `z_` prefix
/// guarantees it never collides with [GeofenceZone.legacyId].
String generateZoneId({DateTime Function() now = DateTime.now, Random? random}) {
  final rnd = random ?? Random();
  final time = now().microsecondsSinceEpoch.toRadixString(36);
  final salt = rnd.nextInt(1 << 32).toRadixString(36);
  return 'z_${time}_$salt';
}
