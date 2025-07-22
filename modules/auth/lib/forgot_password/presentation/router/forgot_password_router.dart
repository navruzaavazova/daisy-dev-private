import 'package:flutter/material.dart';

abstract interface class ForgotPasswordRouter {
  void navigateToVerifyOtp({
    required BuildContext context,
    required String email,
  });

  void navigateToSignUp(BuildContext context);

  void navigateToBack(BuildContext context);
}
