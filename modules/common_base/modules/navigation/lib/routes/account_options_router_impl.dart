import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class AccountOptionsRouterImpl implements AccountOptionsRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToStart(BuildContext context) => context.router.replace(
        StartScreenRoute(),
      );

  @override
  void navigateToSubscriptionStatus(
          {required BuildContext context, required bool isPro}) =>
      context.router.push(
        SubscriptionStatusScreenRoute(isPro: isPro),
      );

  @override
  void navigateToCalendar(BuildContext context) => context.router.push(
        CalendarScreenRoute(),
      );
}
