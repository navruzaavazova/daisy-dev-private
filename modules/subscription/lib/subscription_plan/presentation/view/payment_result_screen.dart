import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class PaymentResultScreen extends StatelessWidget {
  const PaymentResultScreen({super.key, required this.router, required this.isSuccess});
  final PaymentResultRouter router;
  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;

    return Scaffold(
      backgroundColor: color.bgColors.bgSub,
      appBar: MainTopBar(
        title: locale.status,
        isNotificationEnabled: true,
        onNotificationTap: () => router.navigateToNotifications(context),
      ),
      body: isSuccess
          ? PaymentSuccess(
              resultFunc: () => router.navigateToMain(context: context, skipVerify: true),
            )
          : PaymentFail(
              resultFunc: () => router.navigateToUpgradePlan(context),
            ),
    );
  }
}
