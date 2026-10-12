import 'package:native_geofence/native_geofence.dart';

import '../domain/geofence_zone.dart';
import '../domain/geofence_zone_exception.dart';

/// UI text for zone errors. Shared by [GeofenceController] and dialogs.
String zoneErrorText(Object e) => switch (e) {
  InvalidZoneNameException() => 'Название зоны: от 1 до ${GeofenceZone.maxNameLength} символов',
  DuplicateZoneNameException(:final name) => 'Зона «$name» уже существует',
  InvalidZoneRadiusException() =>
    'Радиус зоны: от ${GeofenceZone.minRadiusMeters.round()} '
        'до ${GeofenceZone.maxRadiusMeters.round()} м',
  InvalidZoneLocationException() => 'Некорректные координаты зоны',
  ZoneLimitReachedException(:final max) => 'Можно отслеживать не больше $max зон',
  ZoneNotFoundException() => 'Зона не найдена',
  NativeGeofenceException(code: NativeGeofenceErrorCode.missingLocationPermission) => 'Нет разрешения на геолокацию',
  NativeGeofenceException(code: NativeGeofenceErrorCode.missingBackgroundLocationPermission) =>
    'Нет фонового доступа к геолокации («Всегда»)',
  NativeGeofenceException(:final code, :final message) => 'Ошибка геофенсинга: ${code.name} ${message ?? ''}',
  _ => 'Ошибка: $e',
};
