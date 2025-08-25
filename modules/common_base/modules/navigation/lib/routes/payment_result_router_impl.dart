import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class PaymentResultRouterImpl implements PaymentResultRouter {
  @override
  void navigateToMain(BuildContext context) => context.router.replace(
        HomeScreenRoute(),
      );

  @override
  void navigateToUpgradePlan(BuildContext context) => context.router.push(
        UpgradePlanScreenRoute(),
      );
}
