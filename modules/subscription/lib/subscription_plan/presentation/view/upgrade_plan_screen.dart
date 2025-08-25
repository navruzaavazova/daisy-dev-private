import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class UpgradePlanScreen extends StatelessWidget {
  const UpgradePlanScreen({super.key, required this.router});
  final UpgradePlanRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final icon = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(
              top: 20.h,
              bottom: 20.h,
              left: 20.w,
              right: 20.w,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                icon.happyMainIcon.svg(
                  width: 118.w,
                  height: 115.h,
                ),
                Text(
                  locale.upgradeToPro,
                  style: textStyle.body.mBody32,
                ),
                CommonContainer(
                  width: 240.w,
                  borderRadius: 15.r,
                  borderColor:
                      color.containerColors.greenBorderColor.withValues(
                    alpha: 0.7,
                  ),
                  bgColor: color.containerColors.bgColor,
                  child: OpportunityContainer(),
                ),
                CustomButton(
                  onPressed: () => router.navigateToPaymentResult(context: context, isSuccess: true),
                  borderRadius: 15.r,
                  buttonColor: color.button.bgPrimary,
                  height: 54.h,
                  width: double.infinity,
                  child: Text(
                    '${locale.subscribeFor} \$5',
                    style: textStyle.body.mBody22.copyWith(
                      color: color.textColors.textWarmBlack,
                    ),
                  ),
                ),
                Text(
                  locale.agreement,
                  style: textStyle.body.rBody11,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
