import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class BluetoothSearchRouterImpl implements BluetoothSearchRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  Future<String?> navigateToBluetoothPairing(BuildContext context, String deviceType) =>
      context.router.push<String>(BluetoothPairingScreenRoute(deviceType: deviceType));

  @override
  void backWithResult(BuildContext context, String deviceType) =>
      context.router.pop(deviceType);
}
