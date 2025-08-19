import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class UpgradePlanRouterImpl implements UpgradePlanRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToPaymentResult(BuildContext context) {
    // TODO: implement navigateToPaymentResult
  }
}
