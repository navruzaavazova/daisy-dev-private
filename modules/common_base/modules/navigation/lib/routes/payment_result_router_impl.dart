import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class PaymentResultRouterImpl implements PaymentResultRouter {
  // replaceAll, а не replace: дашборд — корень залогиненного приложения, под
  // ним не должно остаться экрана, с которого сюда пришли.
  @override
  void navigateToMain({required BuildContext context, required bool skipVerify}) => context.router.replaceAll([
        DashboardScreenRoute(),
      ]);

  @override
  void navigateToNotifications(BuildContext context) => context.router.push(
        NotificationsScreenRoute(),
      );

  @override
  void navigateToUpgradePlan(BuildContext context) {
    showDaisyPaywall(
      context,
      mode: PaywallPresentationMode.always,
    );
  }
}
