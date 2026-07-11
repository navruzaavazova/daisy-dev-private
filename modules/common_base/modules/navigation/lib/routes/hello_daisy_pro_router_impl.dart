import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class HelloDaisyProRouterImpl implements HelloDaisyProRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToUpgradePlan(BuildContext context) => context.router.push(
        UpgradePlanScreenRoute(),
      );

  @override
  void navigateToHome({required BuildContext context, required bool skipVerify}) =>
      context.router.replace(
        HomeScreenRoute(skipVerify: skipVerify),
      );

  @override
  void navigateToSubscriptionStatus(BuildContext context) =>
      context.router.replace(SubscriptionStatusScreenRoute());
}
