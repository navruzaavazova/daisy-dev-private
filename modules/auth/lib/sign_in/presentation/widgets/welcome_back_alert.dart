import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WelcomeBackAlert extends StatelessWidget {
  const WelcomeBackAlert({super.key, required this.goHome});
  final VoidCallback goHome;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return CommonAlert(
      navigateTo: goHome,
      content: Column(
        children: [
          SizedBox(height: 10.h),
          Text(
            locale.allSet,
            style: textStyle.body.sfMBody20.copyWith(
              fontWeight: FontWeight.w300,
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            "${locale.welcomeBack} User! 😊",
            style: textStyle.body.cDSBBody18.copyWith(
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            locale.gladToSeeYouAgain,
            style: textStyle.body.oRBody14.copyWith(
              color: color.textColors.textGray600,
            ),
          ),
        ],
      ),
      icon: const SuccessCheck(),
      buttonText: locale.bringMe,
    );
  }
}
