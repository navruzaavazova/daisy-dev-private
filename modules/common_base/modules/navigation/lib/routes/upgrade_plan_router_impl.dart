import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class UpgradePlanRouterImpl implements UpgradePlanRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToPaymentResult({
    required BuildContext context,
    required bool isSuccess,
  }) =>
      context.router.push(
        PaymentResultScreenRoute(
          isSuccess: isSuccess,
        ),
      );


}
