import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class GoalSliderComponents extends StatelessWidget {
  const GoalSliderComponents({
    super.key,
    required this.title,
    required this.currentValue,
    required this.maxValue,
    required this.percentage,
  });
  final String title;
  final double currentValue;
  final double maxValue;
  final int percentage;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles.body;
    return Padding(
      padding: EdgeInsets.only(
        left: 7.w,
        right: 10.w,
        top: 5.h,
        bottom: 5.h,
      ),
      child: Row(
        spacing: 5.w,
        children: [
          asset.goalIcon.svg(),
          CustomRichText(
            firstText: title,
            firstTextTextStyle: textStyle.rBody14,
            secondText: '$percentage%',
            secondTextTextStyle: textStyle.rBody9.copyWith(
              color: color.textColors.textWhite.withValues(
                alpha: 0.7,
              ),
            ),
          ),
          Spacer(),
          CustomRichText(
            firstText: '${currentValue.toInt()}/${maxValue.toInt()}',
            firstTextTextStyle: textStyle.sbBody14,
            secondText: locale.aed,
            secondTextTextStyle: textStyle.rBody9,
          ),
        ],
      ),
    );
  }
}
