import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class GarminWebViewScreenWrapper extends StatelessWidget {
  const GarminWebViewScreenWrapper({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return GarminWebViewScreen(
      url: url,
      router: GarminWebViewRouterImpl(),
    );
  }
}
