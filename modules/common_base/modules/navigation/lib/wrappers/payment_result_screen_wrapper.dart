import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

@RoutePage()
class PaymentResultScreenWrapper extends StatelessWidget {
  const PaymentResultScreenWrapper({super.key, required this.isSuccess});
  final bool isSuccess;
  @override
  Widget build(BuildContext context) {
    return PaymentResultScreen(
      isSuccess: isSuccess,
      router: PaymentResultRouterImpl(),
    );
  }
}
