import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SplashRouterImpl implements SplashRouter {
  @override
  void navigateToStart(BuildContext context) => context.router.replace(
        WelcomeScreenRoute(),
      );

  @override
  void navigateToMain(
          {required BuildContext context, required bool skipVerify}) =>
      context.router.replaceAll([
        HomeScreenRoute(
          skipVerify: skipVerify,
        ),
      ]);
}
