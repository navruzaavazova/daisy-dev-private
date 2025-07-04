import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlatformsForm extends StatelessWidget {
  const PlatformsForm({
    super.key,
    required this.appleFunc,
    required this.googleFunc,
  });
  final VoidCallback appleFunc;
  final VoidCallback googleFunc;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    final assets = Assets.icons;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        spacing: 8.h,
        children: [
          CustomButton(
            onPressed: googleFunc,
            borderRadius: 28.r,
            buttonColor: color.button.bgSecondary,
            // verticalPadding: 10,
            height: 40.h,
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8.h,
              children: [
                assets.googleIcon.svg(),
                Text(
                  locale.continueGoogle,
                  style: textStyle.mBody14.copyWith(
                    color: color.textColors.textWarmBlack,
                  ),
                ),
              ],
            ),
          ),
          CustomButton(
            onPressed: appleFunc,
            borderRadius: 28.r,
            buttonColor: color.button.bgSecondary,
            // verticalPadding: 10,
            height: 40.h,
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                assets.apple2Icon.svg(),
                Text(
                  locale.continueApple,
                  style: textStyle.mBody14.copyWith(
                    color: color.textColors.textWarmBlack,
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
