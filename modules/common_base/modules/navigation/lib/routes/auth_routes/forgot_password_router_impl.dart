import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class ForgotPasswordRouterImpl implements ForgotPasswordRouter {
  @override
  void navigateToVerifyOtp({
    required BuildContext context,
    required String email,
  }) =>
      context.router.push(
        VerifyOtpScreenRoute(
          email: email,
        ),
      );
  @override
  void navigateToSignUp(BuildContext context) => context.router.replace(
        SignUpScreenRoute(),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
