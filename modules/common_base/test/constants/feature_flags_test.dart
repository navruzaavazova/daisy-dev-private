import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('geofenceDemo is off without the define (prod default)', () {
    expect(FeatureFlags.geofenceDemo, isFalse);
  }, skip: const bool.fromEnvironment('GEOFENCE_DEMO') ? 'GEOFENCE_DEMO=true build' : false);
}
