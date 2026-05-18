import 'package:flutter/material.dart';

abstract interface class CreateAccountRouter {
  void navigateToNameIntro(BuildContext context);

  void navigateToSignIn(BuildContext context);

  void navigateToBack(BuildContext context);

  void navigateToMain({
    required BuildContext context,
    required bool skipVerify,
  });
}
