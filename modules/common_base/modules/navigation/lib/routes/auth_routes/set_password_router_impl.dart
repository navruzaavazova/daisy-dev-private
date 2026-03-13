import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SetPasswordRouterImpl implements SetPasswordRouter {
  @override
  void navigateToHome(BuildContext context) => context.router.replace(
        HomeScreenRoute(skipVerify: true),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
