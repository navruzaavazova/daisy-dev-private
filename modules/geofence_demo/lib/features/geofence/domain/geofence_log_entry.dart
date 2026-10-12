enum GeofenceLogType { enter, exit }

/// One line in the on-screen event log.
class GeofenceLogEntry {
  const GeofenceLogEntry({
    required this.type,
    required this.timestamp,
    required this.zoneId,
    this.zoneName,
    this.latitude,
    this.longitude,
  });

  /// Legacy entries (before multi-zone support) have no zone keys and are read
  /// back with `null` zone fields; no migration needed.
  factory GeofenceLogEntry.fromJson(Map<String, dynamic> json) => GeofenceLogEntry(
    type: GeofenceLogType.values.byName(json['type'] as String),
    timestamp: DateTime.parse(json['timestamp'] as String),
    zoneId: json['zoneId'] as String?,
    zoneName: json['zoneName'] as String?,
    latitude: (json['lat'] as num?)?.toDouble(),
    longitude: (json['lon'] as num?)?.toDouble(),
  );

  final GeofenceLogType type;
  final DateTime timestamp;

  /// Zone id (= native geofence id). `null` for legacy entries and when the OS
  /// sent the event without any geofence.
  final String? zoneId;

  /// Snapshot of the zone name at event time; renaming or deleting the zone
  /// doesn't touch the log. `null` if the zone was unknown or legacy entry.
  final String? zoneName;

  /// Device location reported by the OS with the event, if any.
  final double? latitude;
  final double? longitude;

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'timestamp': timestamp.toIso8601String(),
    if (zoneId != null) 'zoneId': zoneId,
    if (zoneName != null) 'zoneName': zoneName,
    if (latitude != null) 'lat': latitude,
    if (longitude != null) 'lon': longitude,
  };
}
