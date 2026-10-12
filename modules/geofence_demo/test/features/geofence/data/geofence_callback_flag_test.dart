import 'package:common_base/common_base.dart' show FeatureFlags;
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_callback.dart';
import 'package:geofence_demo/features/geofence/data/geofence_log_storage.dart';
import 'package:native_geofence/native_geofence.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  ActiveGeofence active(String id) => ActiveGeofence(
    id: id,
    location: const Location(latitude: 41.3, longitude: 69.2),
    radiusMeters: 150,
    triggers: const {GeofenceEvent.enter, GeofenceEvent.exit},
    androidSettings: null,
  );

  GeofenceCallbackParams params(GeofenceEvent event, List<String> zoneIds) =>
      GeofenceCallbackParams(geofences: [for (final id in zoneIds) active(id)], event: event, location: null);

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
  });

  test(
    'onGeofenceEvent is a no-op without GEOFENCE_DEMO (prod over a demo build)',
    () async {
      await onGeofenceEvent(params(GeofenceEvent.enter, ['home']));

      expect(await GeofenceLogStorage().load(), isEmpty);
    },
    // With the flag the callback would reach NotificationService (platform channel); the
    // flag-on path itself is covered through handleGeofenceEvent in geofence_callback_test.
    skip: FeatureFlags.geofenceDemo ? 'GEOFENCE_DEMO=true: guard is open' : false,
  );
}
