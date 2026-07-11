import 'package:flutter/material.dart';

abstract class HelloDaisyProRouter {
  void navigateToUpgradePlan(BuildContext context);

  void navigateToSubscriptionStatus(BuildContext context);

  void navigateToHome({required BuildContext context, required bool skipVerify});

  void back(BuildContext context);
}
