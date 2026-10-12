import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navigation/navigation.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('geofence demo route is registered only with GEOFENCE_DEMO (${FeatureFlags.geofenceDemo})', () {
    final routes = AppRouter().routes;
    final names = routes.map((r) => r.name);

    expect(names.contains(GeofenceDemoScreenRoute.name), FeatureFlags.geofenceDemo);
    if (FeatureFlags.geofenceDemo) {
      final route = routes.singleWhere((r) => r.name == GeofenceDemoScreenRoute.name);
      expect(route.path, RoutesPath.geofenceDemo);
    }
  });
}
