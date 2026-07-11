import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class HelloDaisyProScreen extends StatelessWidget {
  const HelloDaisyProScreen({
    super.key,
    required this.router,
  });

  final HelloDaisyProRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgSub,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 34.w,
            vertical: 20.h,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              icon.happyMainIcon.svg(
                height: 200.h,
                width: 197.w,
              ),
              Column(
                spacing: 20.h,
                children: [
                  Text(
                    locale.sayHelloDaisyPro,
                    style: textStyle.heading.cDSBHead36,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    locale.notificationAllow,
                    style: textStyle.body.sfRBody16.copyWith(color: color.textColors.textSub600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              Column(
                spacing: 10.h,
                children: [
                  CustomButton(
                    onPressed: () => router.back(context),
                    borderRadius: 40.r,
                    buttonColor: color.button.bgSecondary,
                    height: 71.h,
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        locale.notNow,
                        style: textStyle.body.sfMBody20,
                      ),
                    ),
                  ),
                  CustomButton(
                    onPressed: () => router.navigateToSubscriptionStatus(context),
                    borderRadius: 40.r,
                    buttonColor: color.button.bgDark200,
                    height: 71.h,
                    width: double.infinity,
                    child: Center(
                      child: Text(
                        locale.explorePlans,
                        style: textStyle.body.sfMBody20.copyWith(
                          fontWeight: FontWeight.w600,
                          color: color.textColors.textWhite,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
