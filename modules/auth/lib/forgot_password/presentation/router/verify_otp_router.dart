import 'package:flutter/material.dart';

abstract interface class VerifyOtpRouter {
  void navigateToResetPassword({
    required BuildContext context,
    required String email,
    required String otp,
  });

  void navigateToSignUp(BuildContext context);

  void navigateToForgotPassword(BuildContext context);
  
  void navigateToBack(BuildContext context);
}
