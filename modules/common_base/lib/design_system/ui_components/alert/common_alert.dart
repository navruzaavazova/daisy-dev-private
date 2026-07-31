import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CommonAlert extends StatelessWidget {
  const CommonAlert({
    super.key,
    required this.navigateTo,
    required this.content,
    required this.icon,
    required this.buttonText,
  });
  final VoidCallback navigateTo;
  final Widget icon;
  final Widget content;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icons = Assets.icons;

    return DaddyDialog(
      mainWidget: Container(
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
            icon,
            content,
            Padding(
              padding: EdgeInsets.only(
                left: 20.w,
                right: 20.w,
                bottom: 25.h,
                top: 30.h,
              ),
              child: CustomButton(
                onPressed: navigateTo,
                borderRadius: 40.r,
                buttonColor: color.button.bgDark200,
                height: 71.h,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10.w,
                  children: [
                    icons.happyMainIcon.svg(
                      width: 40.5.w,
                      height: 41.2.h,
                    ),
                    Text(
                      buttonText,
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
    );
  }
}
