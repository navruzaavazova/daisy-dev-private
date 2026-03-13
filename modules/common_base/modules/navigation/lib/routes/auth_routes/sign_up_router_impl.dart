import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SignUpRouterImpl implements SignUpRouter {
  @override
  void navigateToMainScreen({
    required BuildContext context, required  bool skipVerify
  }) => context.router.replace(
        HomeScreenRoute(
          skipVerify: skipVerify
        ),
      );

  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToNameField(BuildContext context) => context.router.replace(
        NameFieldScreenRoute(),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToCreateAccount(BuildContext context) => context.router.replace(
        CreateAccountScreenRoute(),
      );
}
