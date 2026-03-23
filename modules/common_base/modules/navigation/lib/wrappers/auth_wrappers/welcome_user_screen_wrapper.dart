import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class WelcomeUserScreenWrapper extends StatelessWidget {
  const WelcomeUserScreenWrapper({super.key, required this.userName});
  final String userName;

  @override
  Widget build(BuildContext context) {
    return WelcomeUserScreen(
      router: WelcomeUserRouterImpl(),
      userName: userName,
    );
  }
}
