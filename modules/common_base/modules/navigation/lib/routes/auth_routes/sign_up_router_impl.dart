import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SignUpRouterImpl implements SignUpRouter {
  @override
  void navigateToMainScreen(BuildContext context) {}

  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToEmailSent(BuildContext context) => context.router.replace(
        EmailSentScreenRoute(),
      );
}
