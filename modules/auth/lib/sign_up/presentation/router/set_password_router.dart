import 'package:flutter/material.dart';

abstract interface class SetPasswordRouter {
  void navigateToVerify({
    required BuildContext context,
    required String email,
  });
  void navigateToBack(BuildContext context);

  void navigateToSignIn(BuildContext context);
}
