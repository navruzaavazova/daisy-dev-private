import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class ResetPasswordRouterImpl implements ResetPasswordRouter {
  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
