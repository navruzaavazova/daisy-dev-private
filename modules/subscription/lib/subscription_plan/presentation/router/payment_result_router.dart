import 'package:flutter/material.dart';

abstract class PaymentResultRouter {
  void navigateToMain({required BuildContext context, required bool skipVerify});

  void navigateToUpgradePlan(BuildContext context);

  void navigateToNotifications(BuildContext context);
}
