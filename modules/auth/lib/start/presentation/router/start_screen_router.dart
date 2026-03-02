import 'package:flutter/material.dart';

abstract interface class StartScreenRouter {
  void navigateToSignUp(BuildContext context);

  void navigateToSignIn(BuildContext context);

  void navigateToWelcome(BuildContext context);

    void navigateToHome(BuildContext context);
}
