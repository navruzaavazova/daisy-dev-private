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
    final icon = Assets.icons;

    return Material(
      color: Colors.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 11.w),
            decoration: BoxDecoration(
              color: color.bgColors.bgWhite,
              borderRadius: BorderRadius.circular(35.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 13.h),
                icon.icCheckmark.svg(
                  width: 65.w,
                  height: 65.h,
                ),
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
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    bottom: 25.h,
                    top: 30.h,
                  ),
                  child: CustomButton(
                    onPressed: goHome,
                    borderRadius: 40.r,
                    buttonColor: color.button.bgDark200,
                    height: 71.h,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10.w,
                      children: [
                        icon.happyMainIcon.svg(
                          width: 40.5.w,
                          height: 41.2.h,
                        ),
                        Text(
                          locale.bringMe,
                          style: textStyle.body.pMBody20.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
