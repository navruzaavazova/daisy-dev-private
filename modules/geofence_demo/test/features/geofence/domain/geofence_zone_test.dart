import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';

void main() {
  final zone = GeofenceZone(
    id: 'z_lq3k9x2a_1f9c0e',
    name: 'Дом',
    latitude: 41.3111,
    longitude: 69.2797,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 12, 9),
  );

  group('GeofenceZone', () {
    test('round-trips through JSON', () {
      final json = zone.toJson();

      expect(json.keys, unorderedEquals(['id', 'name', 'lat', 'lon', 'radius', 'createdAt']));
      expect(GeofenceZone.fromJson(json), zone);
    });

    test('parses integer lat/lon/radius', () {
      final parsed = GeofenceZone.fromJson({
        'id': 'z_1',
        'name': 'Дом',
        'lat': 41,
        'lon': 69,
        'radius': 150,
        'createdAt': '2026-10-12T09:00:00.000Z',
      });

      expect(parsed.latitude, 41.0);
      expect(parsed.longitude, 69.0);
      expect(parsed.radiusMeters, 150.0);
    });

    test('fromJson throws without id', () {
      final json = zone.toJson()..remove('id');

      expect(() => GeofenceZone.fromJson(json), throwsA(anything));
    });

    test('copyWith changes only the name', () {
      final renamed = zone.copyWith(name: 'Работа');

      expect(renamed.name, 'Работа');
      expect(renamed.id, zone.id);
      expect(renamed.latitude, zone.latitude);
      expect(renamed.longitude, zone.longitude);
      expect(renamed.radiusMeters, zone.radiusMeters);
      expect(renamed.createdAt, zone.createdAt);
      expect(zone.copyWith(), zone);
    });
  });

  group('generateZoneId', () {
    test('produces unique, platform-safe ids', () {
      final random = Random(1);
      final now = DateTime.utc(2026, 10, 9, 12);
      final ids = [for (var i = 0; i < 1000; i++) generateZoneId(now: () => now, random: random)];

      expect(ids.toSet(), hasLength(1000));
      for (final id in ids) {
        expect(id, matches(RegExp(r'^z_[a-z0-9]+_[a-z0-9]+$')));
        expect(id.length, lessThan(40));
        expect(id, isNot(GeofenceZone.legacyId));
      }
    });
  });
}
