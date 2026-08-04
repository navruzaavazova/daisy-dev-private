import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class CreateAccountRouterImpl implements CreateAccountRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToNameIntro(BuildContext context) => context.router.push(
        NameIntroScreenRoute(),
      );

  @override
  void navigateToSignIn(BuildContext context) => context.router.push(
        SignInScreenRoute(),
      );

  @override
  void navigateToMain({required BuildContext context, required bool skipVerify}) => context.router.replaceAll([
        HomeScreenRoute(
          skipVerify: skipVerify,
        ),
      ]);
}
