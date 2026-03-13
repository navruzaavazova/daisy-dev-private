import 'package:flutter/material.dart';

abstract interface class SignUpRouter {
  void navigateToMainScreen({
    required BuildContext context, required  bool skipVerify
  });

  void navigateToSignIn(BuildContext context);

  void navigateToCreateAccount(BuildContext context);

  void navigateToNameField(BuildContext context);

  void navigateToBack(BuildContext context);
}
