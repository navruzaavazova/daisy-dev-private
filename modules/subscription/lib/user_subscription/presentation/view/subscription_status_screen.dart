import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusScreen extends StatelessWidget {
  const SubscriptionStatusScreen(
      {super.key, required this.router, required this.isPro});
  final SubscriptionStatusRouter router;
  final bool isPro;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      appBar: AppBar(
        foregroundColor: color.button.bgSecondary,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: UnderlineText(
          underlined: isPro ? locale.pro : locale.free,
          plain: '${locale.subscription} ',
          textStyle: textStyle.body.mBody32,
          underlineOnLeft: false,
        ),
      ),
      body: isPro
          ? SubscriptionPro(
              back: () => router.back(context),
            )
          : SubscriptionFree(
              upgradePlanFunc: () => router.navigateToUpgradePlan(context),
            ),
    );
  }
}
