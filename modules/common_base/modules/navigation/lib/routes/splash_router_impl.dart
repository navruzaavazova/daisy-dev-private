import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SplashRouterImpl implements SplashRouter {
  @override
  void navigateToStart(BuildContext context) => context.router.replace(
        StartScreenRoute(),
      );

  @override
  void navigateToMain(BuildContext context) => context.router.replace(
        HomeScreenRoute(),
      );
}
