import 'package:flutter/material.dart';

abstract class PaywallRouter {
  void navigateToPaymentSuccess({required BuildContext context});

  void navigateToPaymentFailure({required BuildContext context});
}
