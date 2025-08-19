import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class UpgradePlanScreenWrapper extends StatelessWidget {
  const UpgradePlanScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradePlanScreen(
      router: UpgradePlanRouterImpl(),
    );
  }
}
