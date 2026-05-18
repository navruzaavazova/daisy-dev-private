import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class HealthConnectionRouterImpl implements HealthConnectionRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToBluetoothSearch(BuildContext context) => context.router.push(
        BluetoothSearchScreenRoute(),
      );

  @override
  void navigateToDeviceConnection({
    required BuildContext context,
    required bool isGarmin,
  }) {
    context.router.push(
      DeviceConnectionScreenRoute(
        isGarmin: isGarmin,
      ),
    );
  }
}
