import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusRouterImpl implements SubscriptionStatusRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToUpgradePlan(BuildContext context) {
    // TODO: implement navigateToUpgradePlan
  }
}
