import 'package:flutter/material.dart';

abstract interface class SignInRouter {
  void navigateToMainScreen(BuildContext context);

  void navigateToSignUp(BuildContext context);

  void navigateToForgotPassword(BuildContext context);
  
  void navigateToBack(BuildContext context);
}
