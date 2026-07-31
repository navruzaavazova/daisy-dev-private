import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class PaywallRouterImpl implements PaywallRouter {
  @override
  void navigateToPaymentSuccess({required BuildContext context}) =>
      context.router.push(
        PaymentResultScreenRoute(isSuccess: true),
      );

  @override
  void navigateToPaymentFailure({required BuildContext context}) =>
      context.router.push(
        PaymentResultScreenRoute(isSuccess: false),
      );
}
