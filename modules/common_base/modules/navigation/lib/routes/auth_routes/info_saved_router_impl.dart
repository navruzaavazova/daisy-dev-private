import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class InfoSavedRouterImpl implements InfoSavedRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToHome({
    required BuildContext context,
    required bool skipVerify,
  }) =>
      context.router.replaceAll([
        HomeScreenRoute(skipVerify: skipVerify),
      ]);
}
