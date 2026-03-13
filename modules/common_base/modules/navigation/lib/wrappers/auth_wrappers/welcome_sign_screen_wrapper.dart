import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class WelcomeSignScreenWrapper extends StatelessWidget {
  const WelcomeSignScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomeSignScreen(
      router: WelcomeSignRouterImpl(),
    );
  }
}
