import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';


@RoutePage()
class HealthScreenWrapper extends StatelessWidget {
  const HealthScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return HealthScreen(
      router: HealthRouterImpl(),
    );
  }
}
