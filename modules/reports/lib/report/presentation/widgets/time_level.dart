import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class TimeLevel extends StatelessWidget {
  const TimeLevel({
    super.key,
    required this.duration,
  });
  final String duration;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 10.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${locale.timeInCategory}:",
            style: textStyle.body.sbBody14.copyWith(
              color: color.textColors.textWhite,
            ),
          ),
          Spacer(),
          Text(
            duration,
            style: textStyle.body.sbBody32.copyWith(
              color: color.textColors.textDarkPastelGreen,
            ),
          ),
        ],
      ),
    );
  }
}
