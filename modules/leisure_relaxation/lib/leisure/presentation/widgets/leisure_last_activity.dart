import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LeisureLastActivity extends StatelessWidget {
  const LeisureLastActivity({
    super.key,
    required this.category,
    required this.days,
    required this.title,
    required this.duration,
  });
  final String category;
  final String days;
  final String title;
  final String duration;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final formattedDuration = Formatter.cutAfterDot(duration);
    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.only(
          left: 13.w,
          top: 3.h,
          right: 15.w,
          bottom: 5.h,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  spacing: 19.w,
                  children: [
                    Text(
                      category,
                      style: textStyle.body.rBody9,
                    ),
                    Text(
                      days,
                      style: textStyle.body.rBody9,
                    ),
                  ],
                ),
                Text(
                  title,
                  style: textStyle.body.sbBody14.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
              ],
            ),
            ClockFace(
              duration: formattedDuration,
                textStyle: textStyle.body.sbBody32.copyWith(
                  fontSize: formattedDuration.length > 8
                      ? 24
                      : textStyle.body.sbBody32.fontSize,
                  color: color.textColors.textDarkPastelGreen,
                ),
            ),
          ],
        ),
      ),
    );
  }


}
