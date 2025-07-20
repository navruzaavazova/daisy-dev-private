import 'package:flutter/material.dart';

abstract interface class VerifyOtpRouter {
  void navigateToResetPassword(BuildContext context);
  void navigateToSignIn(BuildContext context);
  void navigateToForgotPassword(BuildContext context);
}
