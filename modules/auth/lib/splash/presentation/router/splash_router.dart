import 'package:flutter/material.dart';

abstract interface class SplashRouter {
  void navigateToStart(BuildContext context);

  void navigateToMain({
    required BuildContext context, required  bool skipVerify
  });
}
