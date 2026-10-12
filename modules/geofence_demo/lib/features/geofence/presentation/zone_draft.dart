import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

import '../domain/geofence_zone.dart';

/// A zone being placed on the map, not yet saved.
@immutable
class ZoneDraft {
  const ZoneDraft({required this.center, required this.radiusMeters});

  final LatLng center;
  final double radiusMeters;

  ZoneDraft copyWith({LatLng? center, double? radiusMeters}) =>
      ZoneDraft(center: center ?? this.center, radiusMeters: radiusMeters ?? this.radiusMeters);

  @override
  bool operator ==(Object other) => other is ZoneDraft && other.center == center && other.radiusMeters == radiusMeters;

  @override
  int get hashCode => Object.hash(center, radiusMeters);

  @override
  String toString() => 'ZoneDraft($center, ${radiusMeters}m)';
}

extension GeofenceZoneCenter on GeofenceZone {
  LatLng get center => LatLng(latitude, longitude);
}
