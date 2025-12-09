import 'package:flutter/material.dart';

abstract interface class SignInRouter {
  void navigateToMainScreen({
    required BuildContext context, required  bool skipVerify
  });

  void navigateToSignUp(BuildContext context);

  void navigateToForgotPassword(BuildContext context);

  void navigateToBack(BuildContext context);
}
