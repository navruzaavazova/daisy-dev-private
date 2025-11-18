import 'package:auto_route/auto_route.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class MoneyRouterImpl implements MoneyRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );

  @override
  void navigateToTransaction(BuildContext context) => context.router.push(
        MoneyTransactionScreenRoute(),
      );

  @override
  void navigateToUpcoming(BuildContext context) => context.router.push(
        MoneyUpcomingScreenRoute(),
      );

  @override
  void navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  }) =>
      context.router.push(
        EventsScreenRoute(
          categoryId: categoryId,
          categoryName: categoryName,
        ),
      );
}
