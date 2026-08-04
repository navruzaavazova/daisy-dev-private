import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class PaymentResultRouterImpl implements PaymentResultRouter {
  @override
  void navigateToMain({required BuildContext context, required bool skipVerify}) => context.router.replace(
        HomeScreenRoute(skipVerify: skipVerify),
      );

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
