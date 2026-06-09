import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class BluetoothPairingRouterImpl implements BluetoothPairingRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void backWithDevice(BuildContext context, String deviceType) =>
      context.router.pop(deviceType);
}
