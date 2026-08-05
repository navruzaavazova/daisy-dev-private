import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusRouterImpl implements SubscriptionStatusRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToUpgradePlan(BuildContext context) {
    showDaisyPaywall(context);
  }

  // replaceAll, а не replace: дашборд — корень залогиненного приложения, под
  // ним не должно остаться экрана, с которого сюда пришли.
  @override
  void navigateToHome({required BuildContext context, required bool skipVerify}) => context.router.replaceAll([
        DashboardScreenRoute(),
      ]);
}
