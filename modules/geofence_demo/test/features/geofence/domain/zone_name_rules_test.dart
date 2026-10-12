import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone_exception.dart';
import 'package:geofence_demo/features/geofence/domain/zone_name_rules.dart';

void main() {
  GeofenceZone zone(String name) => GeofenceZone(
    id: 'z_1',
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 9),
  );

  group('validateZoneName', () {
    test('trims the name', () {
      expect(validateZoneName('  Дом '), 'Дом');
    });

    test('rejects empty and blank names', () {
      expect(() => validateZoneName(''), throwsA(isA<InvalidZoneNameException>()));
      expect(() => validateZoneName('   '), throwsA(isA<InvalidZoneNameException>()));
    });

    test('accepts 40 characters, rejects 41', () {
      expect(validateZoneName('a' * 40), 'a' * 40);
      expect(() => validateZoneName('a' * 41), throwsA(isA<InvalidZoneNameException>()));
    });
  });

  group('checkZoneNameUnique', () {
    test('duplicate is case-insensitive', () {
      expect(() => checkZoneNameUnique([zone('Дом')], 'дом'), throwsA(isA<DuplicateZoneNameException>()));
    });

    test('empty list is fine', () {
      expect(() => checkZoneNameUnique(const [], 'Дом'), returnsNormally);
    });
  });
}
