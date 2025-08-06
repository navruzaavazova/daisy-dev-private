import 'package:auto_route/auto_route.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class MoneyTransactionScreenWrapper extends StatelessWidget {
  const MoneyTransactionScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MoneyTransactionScreen(
      router: MoneyTransactionRouterImpl(),
    );
  }
}
