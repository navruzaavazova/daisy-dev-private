import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class StartRouterImpl implements StartScreenRouter {
  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToSignUp(BuildContext context) => context.router.replace(
        SignUpScreenRoute(),
      );

  @override
  void navigateToWelcome(BuildContext context) {
    context.router.replace(
      WelcomeScreenRoute(),
    );
  }

  @override
  void navigateToHome(BuildContext context) {
    context.router.replaceAll([
      HomeScreenRoute(
        skipVerify: true,
      ),
    ]);
  }
}
