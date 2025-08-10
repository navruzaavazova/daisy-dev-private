import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivityTimeContainer extends StatelessWidget {
  const ActivityTimeContainer({
    required this.firstText,
    required this.icon,
    required this.secondText,
    this.thirdText,
    this.fourthText,
    super.key,
  });
  final String firstText;
  final String secondText;
  final String? thirdText;
  final String? fourthText;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.pastelBgColor.withValues(
        alpha: 0.3,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 5.h,
          horizontal: 5.w,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.containerColors.pastelBgColor,
              ),
              child: SizedBox(
                height: 20.h,
                width: 20.w,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 6.h,
                    left: 5.w,
                    right: 5.w,
                    bottom: 5.h,
                  ),
                  child: icon,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 8.w,
                right: 15.w,
              ),
              child: Row(
                children: [
                  CustomRichText(
                    firstText: firstText,
                    firstTextTextStyle: textStyle.body.sbBody14,
                    secondText: secondText,
                    secondTextTextStyle: textStyle.body.rBody9,
                  ),
                  if (thirdText != null)
                    CustomRichText(
                      firstText: ' $thirdText',
                      firstTextTextStyle: textStyle.body.sbBody14,
                      secondText: fourthText ?? '',
                      secondTextTextStyle: textStyle.body.rBody9,
                    ),
                ],
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: color.containerColors.pastelBgColor.withValues(
                  alpha: 0.1,
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.containerColors.pastelBgColor.withValues(
                    alpha: 0.3,
                  ),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                    top: 5.h, left: 5.w, right: 5.w, bottom: 5.h),
                child: asset.arrowRight.svg(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
