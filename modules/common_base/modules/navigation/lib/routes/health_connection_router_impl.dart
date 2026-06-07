import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class HealthConnectionRouterImpl implements HealthConnectionRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  Future<String?> navigateToBluetoothSearch(BuildContext context) =>
      context.router.push<String>(BluetoothSearchScreenRoute());

  @override
  Future<bool?> navigateToDeviceConnection({
    required BuildContext context,
    required bool isGarmin,
  }) {
    return context.router.push<bool>(
      DeviceConnectionScreenRoute(
        isGarmin: isGarmin,
      ),
    );
  }

  @override
  Future<void> navigateToHealthDashboard(BuildContext context) =>
      context.router.push(HealthScreenRoute(isNewUser: false));
}
