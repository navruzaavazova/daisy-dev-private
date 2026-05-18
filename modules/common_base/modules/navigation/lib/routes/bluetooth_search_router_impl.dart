import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

class BluetoothSearchRouterImpl implements BluetoothSearchRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToBluetoothPairing(BuildContext context) => context.router.push(
        BluetoothPairingScreenRoute(),
      );
}
