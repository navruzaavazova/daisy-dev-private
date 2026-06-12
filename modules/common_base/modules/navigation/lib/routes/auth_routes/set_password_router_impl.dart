import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SetPasswordRouterImpl implements SetPasswordRouter {
  @override
  void navigateToVerify({
    required BuildContext context,
    required String email,
  }) => context.router.replace(
        VerifyScreenRoute(
          email: email,
        ),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToSignIn(BuildContext context) => context.router.push(
        SignInScreenRoute(),
      );
}
