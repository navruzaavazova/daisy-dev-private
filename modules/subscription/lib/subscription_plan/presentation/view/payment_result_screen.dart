import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class PaymentResultScreen extends StatelessWidget {
  const PaymentResultScreen(
      {super.key, required this.router, required this.isSuccess});
  final PaymentResultRouter router;
  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isSuccess? PaymentSuccess(): PaymentFail(),
    );
  }
}
