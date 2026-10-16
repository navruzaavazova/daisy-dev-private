import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('geofenceDemo is off without the define (prod default)', () {
    expect(FeatureFlags.geofenceDemo, isFalse);
  }, skip: const bool.fromEnvironment('GEOFENCE_DEMO') ? 'GEOFENCE_DEMO=true build' : false);

  test('geofenceDemoMarker is present exactly when the flag is on', () {
    // scripts/build_ipa.sh greps the binary for this literal in both directions.
    expect(FeatureFlags.geofenceDemoMarker.isNotEmpty, FeatureFlags.geofenceDemo);
    expect(FeatureFlags.geofenceDemoMarker, FeatureFlags.geofenceDemo ? 'DAISY_GEOFENCE_DEMO_BUILD' : '');
  });
}
