import 'package:flutter/material.dart';

abstract interface class SignUpRouter {
  void navigateToMainScreen(BuildContext context);

  void navigateToSignIn(BuildContext context);

  void navigateToEmailSent(BuildContext context);

  void navigateToBack(BuildContext context);
}
