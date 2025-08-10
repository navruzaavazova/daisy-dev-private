import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureAddActivity extends StatelessWidget {
  const LeisureAddActivity({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return CommonContainer(
      width: double.infinity,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.2,
      ),
      bgColor: color.containerColors.pastelBgColor.withValues(
        alpha: 0.2,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical: 11.h,
        ),
        child: Row(
          spacing: 12.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: color.containerColors.pastelBgColor,
                borderRadius: BorderRadius.circular(
                  8.r,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 9.h,
                  vertical: 9.w,
                ),
                child: asset.plus.svg(
                  width: 9.w,
                  height: 9.h,
                ),
              ),
            ),
            Text(
              locale.addActivity,
              style: textStyle.body.rBody14.copyWith(
                color: color.textColors.textWhite.withValues(
                  alpha: 0.7,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
