import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';

void main() {
  group('GeofenceLogEntry', () {
    test('round-trips through JSON with coordinates', () {
      final entry = GeofenceLogEntry(
        type: GeofenceLogType.exit,
        timestamp: DateTime.utc(2026, 10, 9, 12, 30, 15),
        zoneId: null,
        latitude: 41.3111,
        longitude: 69.2797,
      );

      final restored = GeofenceLogEntry.fromJson(entry.toJson());

      expect(restored.type, GeofenceLogType.exit);
      expect(restored.timestamp, entry.timestamp);
      expect(restored.latitude, 41.3111);
      expect(restored.longitude, 69.2797);
    });

    test('omits missing coordinates (iOS sends no location)', () {
      final entry = GeofenceLogEntry(type: GeofenceLogType.enter, timestamp: DateTime.utc(2026), zoneId: null);

      final json = entry.toJson();

      expect(json.containsKey('lat'), isFalse);
      expect(json.containsKey('lon'), isFalse);
      expect(GeofenceLogEntry.fromJson(json).latitude, isNull);
    });

    test('parses integer coordinates', () {
      final entry = GeofenceLogEntry.fromJson({
        'type': 'enter',
        'timestamp': '2026-01-01T00:00:00.000Z',
        'lat': 41,
        'lon': 69,
      });

      expect(entry.latitude, 41.0);
      expect(entry.longitude, 69.0);
    });

    test('round-trips zone id and name', () {
      final entry = GeofenceLogEntry(
        type: GeofenceLogType.enter,
        timestamp: DateTime.utc(2026),
        zoneId: 'z_1',
        zoneName: 'Дом',
      );

      final json = entry.toJson();
      final restored = GeofenceLogEntry.fromJson(json);

      expect(json['zoneId'], 'z_1');
      expect(json['zoneName'], 'Дом');
      expect(restored.zoneId, 'z_1');
      expect(restored.zoneName, 'Дом');
    });

    test('omits null zone fields', () {
      final json = GeofenceLogEntry(type: GeofenceLogType.exit, timestamp: DateTime.utc(2026), zoneId: null).toJson();

      expect(json.containsKey('zoneId'), isFalse);
      expect(json.containsKey('zoneName'), isFalse);
    });

    test('parses legacy JSON without zone keys', () {
      final entry = GeofenceLogEntry.fromJson({
        'type': 'exit',
        'timestamp': '2026-01-01T00:00:00.000Z',
        'lat': 41.3,
        'lon': 69.2,
      });

      expect(entry.type, GeofenceLogType.exit);
      expect(entry.zoneId, isNull);
      expect(entry.zoneName, isNull);
      expect(entry.latitude, 41.3);
    });
  });
}
