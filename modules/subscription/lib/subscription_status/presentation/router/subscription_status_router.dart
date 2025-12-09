import 'package:flutter/material.dart';

abstract class SubscriptionStatusRouter {
  void navigateToUpgradePlan(BuildContext context);

  void navigateToHome({
    required BuildContext context, required  bool skipVerify
  });

  void back(BuildContext context);
}
