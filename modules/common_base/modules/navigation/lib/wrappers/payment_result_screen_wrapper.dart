import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class PaymentResultScreenWrapper extends StatelessWidget {
  const PaymentResultScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return PaymentResultScreen(
      router: PaymentResultRouterImpl(),
    );
  }
}
