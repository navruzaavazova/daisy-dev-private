import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class AddHealthActivity extends StatelessWidget {
  const AddHealthActivity({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return CommonContainer(
      width: 172.w,
      height: 113.h,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.2,
      ),
      bgColor: color.containerColors.pastelBgColor.withValues(
        alpha: 0.2,
      ),
      child: Column(
        spacing: 7.h,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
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
                horizontal: 6.h,
                vertical: 6.w,
              ),
              child: asset.plus.svg(
                width: 7.w,
                height: 7.h,
              ),
            ),
          ),
          Text(
            locale.addWidget,
            style: textStyle.body.rBody9.copyWith(
              color: color.textColors.textWhite.withValues(
                alpha: 0.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
