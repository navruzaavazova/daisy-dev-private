import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class VerifyOtpRouterImpl implements VerifyOtpRouter {
  @override
  void navigateToResetPassword({
    required BuildContext context,
    required String email,
    required String otp,
  }) =>
      context.router.replace(
        ResetPasswordScreenRoute(
          email: email,
          otp: otp,
        ),
      );
  @override
  void navigateToSignUp(BuildContext context) => context.router.replace(
        SignUpScreenRoute(),
      );

  @override
  void navigateToForgotPassword(BuildContext context) => context.router.pop(
        ForgotPasswordScreenRoute(),
      );

  @override
  void navigateToBack(BuildContext context) => context.router.pop();
}
