import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusScreen extends StatelessWidget {
  const SubscriptionStatusScreen({
    super.key,
    required this.router,
  });
  final SubscriptionStatusRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final image = Assets.images;
    final icon = Assets.icons;

    return Scaffold(
      backgroundColor: color.bgColors.bgSub,
      appBar: MainTopBar(
        title: locale.plans,
        icon: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 14.5,
            vertical: 14.5,
          ),
          child: icon.icShare.svg(
            height: 24.h,
            width: 24.w,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 18.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              image.subscriptionPlansImage.image(
                height: 412.h,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              Text(
                locale.fitnessReports,
                style: textStyle.heading.cDMHead24.copyWith(
                  fontSize: 36.sp,
                ),
              ),
              Text(
                locale.notificationAllow,
                style: textStyle.body.sfRBody16.copyWith(
                  color: color.textColors.textSub600,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 16.h,
                  bottom: 30.h,
                ),
                child: CustomButton(
                  onPressed: () => router.navigateToUpgradePlan(context),
                  borderRadius: 100.r,
                  buttonColor: color.bgColors.bgBlack.withValues(
                    alpha: 0.05,
                  ),
                  height: 52.h,
                  width: 144.h,
                  child: Center(
                    child: Text(
                      locale.download,
                      style: textStyle.body.sfMBody20,
                    ),
                  ),
                ),
              ),
              DotsIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
