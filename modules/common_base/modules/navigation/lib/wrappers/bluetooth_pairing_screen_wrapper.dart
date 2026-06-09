import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class BluetoothPairingScreenWrapper extends StatelessWidget {
  const BluetoothPairingScreenWrapper({
    required this.deviceType,
    super.key,
  });

  final String deviceType;

  @override
  Widget build(BuildContext context) {
    return BluetoothPairingScreen(
      router: BluetoothPairingRouterImpl(),
      deviceType: deviceType,
    );
  }
}
