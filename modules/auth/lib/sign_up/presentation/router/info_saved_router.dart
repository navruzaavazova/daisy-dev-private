import 'package:flutter/material.dart';

abstract interface class InfoSavedRouter {
  void navigateToBack(BuildContext context);
  void navigateToHome(
      {required BuildContext context, required bool skipVerify});
  void navigateToSignIn(BuildContext context);
}
