import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureLastActivity extends StatelessWidget {
  const LeisureLastActivity({
    super.key,
    required this.category,
    required this.days,
    required this.title, required this.hour, required this.minute, required this.seconds,
  });
  final String category;
  final String days;
  final String title;
  final String hour;
  final String minute;
  final String seconds;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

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
                      '$days ${locale.ago}',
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
            ClockFace(hour: hour, minute: minute, seconds: seconds, textStyle: textStyle.body.sbBody32.copyWith(color: color.textColors.textDarkPastelGreen,),),
          ],
        ),
      ),
    );
  }
}
