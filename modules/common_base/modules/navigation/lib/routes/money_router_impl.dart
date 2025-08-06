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
  void navigateToTransaction(BuildContext context) {
    // TODO: implement navigateToTransaction
  }

  @override
  void navigateToUpcoming(BuildContext context) {
    // TODO: implement navigateToUpcoming
  }
}
