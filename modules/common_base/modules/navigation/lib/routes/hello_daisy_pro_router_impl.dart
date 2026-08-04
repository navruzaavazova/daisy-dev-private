import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class HelloDaisyProRouterImpl implements HelloDaisyProRouter {
  @override
  void back(BuildContext context) => context.router.pop();

  @override
  void navigateToUpgradePlan(BuildContext context) {
    showDaisyPaywall(context);
  }

  @override
  void navigateToHome({required BuildContext context, required bool skipVerify}) => context.router.replace(
        HomeScreenRoute(skipVerify: skipVerify),
      );

  /// Не сразу на пейвол: сначала промо-карусель Plans, а уже с её последнего
  /// слайда пользователь уходит на оплату.
  @override
  void navigateToSubscriptionStatus(BuildContext context) => context.router.push(SubscriptionStatusScreenRoute());
}
