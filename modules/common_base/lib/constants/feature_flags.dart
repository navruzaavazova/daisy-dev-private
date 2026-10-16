/// Compile-time feature flags (`--dart-define`). Default: off (prod).
abstract final class FeatureFlags {
  /// Hidden geofence demo: Account option, route, background callback.
  /// Debug/internal builds only: `--dart-define=GEOFENCE_DEMO=true`.
  static const bool geofenceDemo = bool.fromEnvironment('GEOFENCE_DEMO');

  /// Present in the AOT snapshot only when the flag is on; scripts/build_ipa.sh greps for it.
  static const String geofenceDemoMarker = geofenceDemo ? 'DAISY_GEOFENCE_DEMO_BUILD' : '';
}
