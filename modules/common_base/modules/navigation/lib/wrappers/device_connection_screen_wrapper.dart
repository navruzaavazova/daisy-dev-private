import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class DeviceConnectionScreenWrapper extends StatelessWidget {
  const DeviceConnectionScreenWrapper({super.key, required this.isGarmin});
  final bool isGarmin;

  @override
  Widget build(BuildContext context) {
    return DeviceConnectionScreen(
      isGarmin: isGarmin,
      router: DeviceConnectionRouterImpl(),
      garminRouter: GarminSyncRouterImpl(),
      whoopRouter: WhoopSyncRouterImpl(),
    );
  }
}
