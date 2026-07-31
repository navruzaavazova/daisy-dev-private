import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class RelaxedHours extends StatelessWidget {
  const RelaxedHours({
    super.key,
    required this.hours,
    required this.minutes,
  });
  final int hours;
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    return Column(
      spacing: 8.h,
      children: [
        RichText(
          text: TextSpan(
              style: textStyle.heading.cDSBHead48.copyWith(
                color: colors.textColors.textGrey900,
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(
                  text: '$hours',
                ),
                TextSpan(
                  text: locale.hr,
                  style: textStyle.heading.cDRHead24.copyWith(
                    color: colors.textColors.textGrey900,
                  ),
                ),
                TextSpan(
                  text: ' $minutes',
                ),
                TextSpan(
                  text: locale.min,
                  style: textStyle.heading.cDRHead24.copyWith(
                    color: colors.textColors.textGrey900,
                  ),
                ),
              ]),
        ),
        Text(
          locale.relaxedHours,
          style: textStyle.body.cDRBody20,
        ),
      ],
    );
  }
}
