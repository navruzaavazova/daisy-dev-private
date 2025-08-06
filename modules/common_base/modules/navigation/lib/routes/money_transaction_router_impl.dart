import 'package:auto_route/auto_route.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class MoneyTransactionRouterImpl implements MoneyTransactionRouter{
    @override
  void navigateToBack(BuildContext context) => context.router.pop();

    @override
  void navigateToProfile(BuildContext context) => context.router.push(
        AccountOptionsScreenRoute(),
      );
}