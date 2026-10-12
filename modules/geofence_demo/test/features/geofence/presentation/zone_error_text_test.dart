import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone_exception.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_error_text.dart';
import 'package:native_geofence/native_geofence.dart';

void main() {
  test('domain exceptions', () {
    expect(zoneErrorText(const InvalidZoneNameException()), 'Название зоны: от 1 до 40 символов');
    expect(zoneErrorText(const DuplicateZoneNameException('Дом')), 'Зона «Дом» уже существует');
    expect(zoneErrorText(const InvalidZoneRadiusException(50)), 'Радиус зоны: от 100 до 300 м');
    expect(zoneErrorText(const InvalidZoneLocationException()), 'Некорректные координаты зоны');
    expect(zoneErrorText(const ZoneLimitReachedException(20)), 'Можно отслеживать не больше 20 зон');
    expect(zoneErrorText(const ZoneNotFoundException('z_1')), 'Зона не найдена');
  });

  test('native geofence codes', () {
    expect(
      zoneErrorText(NativeGeofenceException(code: NativeGeofenceErrorCode.missingLocationPermission)),
      'Нет разрешения на геолокацию',
    );
    expect(
      zoneErrorText(NativeGeofenceException(code: NativeGeofenceErrorCode.missingBackgroundLocationPermission)),
      'Нет фонового доступа к геолокации («Всегда»)',
    );
    expect(
      zoneErrorText(NativeGeofenceException(code: NativeGeofenceErrorCode.pluginInternal)),
      startsWith('Ошибка геофенсинга: pluginInternal'),
    );
  });

  test('unknown error contains its toString', () {
    final error = Exception('boom');

    expect(zoneErrorText(error), contains(error.toString()));
  });
}
