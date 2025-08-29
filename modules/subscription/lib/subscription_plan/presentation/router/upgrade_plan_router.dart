import 'package:flutter/material.dart';

abstract class UpgradePlanRouter {
  void navigateToBack(BuildContext context);
  void navigateToPaymentResult(
      {required BuildContext context, required bool isSuccess});
}
