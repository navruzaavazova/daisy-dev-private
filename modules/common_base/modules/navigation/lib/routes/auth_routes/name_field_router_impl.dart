import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class NameFieldRouterImpl implements NameFieldRouter {
  @override
  void navigateToWelcomeUser({
    required BuildContext context,
    required String userName,
  }) =>
      context.router.push(
        WelcomeUserScreenRoute(
          userName: userName,
        ),
      );
}
