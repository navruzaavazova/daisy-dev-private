import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class VerifyOtpRouterImpl implements VerifyOtpRouter {
  @override
  void navigateToResetPassword(BuildContext context) => context.router.replace(
        ResetPasswordScreenRoute(),
      );
  @override
  void navigateToSignIn(BuildContext context) => context.router.replace(
        SignInScreenRoute(),
      );

  @override
  void navigateToForgotPassword(BuildContext context) => context.router.pop(
        ForgotPasswordScreenRoute(),
      );
}
