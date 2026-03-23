import 'package:flutter/material.dart';

abstract interface class NameFieldRouter {
  void navigateToWelcomeUser({
    required BuildContext context,
    required String userName,
  });

}
