import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geofence_demo/geofence_demo.dart';

/// Hidden demo (FeatureFlags.geofenceDemo). No DI: controllers build their own deps.
@RoutePage()
class GeofenceDemoScreenWrapper extends StatelessWidget {
  const GeofenceDemoScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) => const GeofenceScreen();
}
