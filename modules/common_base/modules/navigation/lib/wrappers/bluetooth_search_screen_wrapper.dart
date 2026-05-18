import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class BluetoothSearchScreenWrapper extends StatelessWidget {
  const BluetoothSearchScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BluetoothSearchScreen(
      router: BluetoothSearchRouterImpl(),
    );
  }
}
