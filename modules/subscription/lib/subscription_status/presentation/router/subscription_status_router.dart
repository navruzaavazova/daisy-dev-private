import 'package:flutter/material.dart';

abstract class SubscriptionStatusRouter {
  void navigateToUpgradePlan(BuildContext context);

  void navigateToHome(BuildContext context);

  void back(BuildContext context);
}
