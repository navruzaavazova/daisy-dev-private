import 'package:auto_route/auto_route.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class MoneyUpcomingScreenWrapper extends StatelessWidget {
  const MoneyUpcomingScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MoneyUpcomingScreen(
      router: MoneyUpcomingRouterImpl(),
    );
  }
}
