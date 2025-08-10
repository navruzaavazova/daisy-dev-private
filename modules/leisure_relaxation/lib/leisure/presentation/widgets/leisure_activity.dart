import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureActivity extends StatelessWidget {
  const LeisureActivity({
    super.key,
    required this.category,
    required this.days,
    required this.title,
    required this.hour,
    required this.minute,
    required this.seconds,
    required this.onTap,
    required this.description,
  });
  final String category;
  final String days;
  final String title;
  final String hour;
  final String minute;
  final String seconds;
  final VoidCallback onTap;
  final String description;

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
          bottom: 7.h,
        ),
        child: Column(
          spacing: 4.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          style: textStyle.body.rBody9.copyWith(
                            color: color.textColors.textWhite.withValues(
                              alpha: 0.5,
                            ),
                          ),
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
                  hour: hour,
                  minute: minute,
                  seconds: seconds,
                  textStyle: textStyle.body.sbBody32.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 220.w,
                  height: 30.h,
                  child: Text(
                    description,
                    style: textStyle.body.rBody9,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: onTap,
                    child: Text(
                      '${locale.edit}/${locale.remove}',
                      style: textStyle.body.rBody9.copyWith(
                        color: color.textColors.textWhite.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
