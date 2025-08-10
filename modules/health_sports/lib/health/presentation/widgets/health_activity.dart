import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthActivity extends StatelessWidget {
  const HealthActivity({
    super.key,
    required this.title,
    required this.icon,
    required this.detail1,
    required this.detail2,
    this.detail3,
    required this.hour,
    required this.minute,
    required this.seconds,
  });
  final String title;
  final String hour;
  final String minute;
  final String seconds;
  final Widget icon;
  final Widget detail1;
  final Widget detail2;
  final Widget? detail3;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: 172.w,
      height: 113.h,
      borderRadius: 15.r,
      borderColor:color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.only(
          top: 12.h,
          left: 15.w,
          right: 11.w,
          bottom: 13.h,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: textStyle.body.sbBody14,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.button.bgPrimary,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 4.h,
                      horizontal: 6.w,
                    ),
                    child: icon,
                  ),
                ),
              ],
            ),
            ClockFace(
              hour: hour,
              minute: minute,
              seconds: seconds,
              textStyle: textStyle.body.sbBody25.copyWith(
                color: color.textColors.textDarkPastelGreen,
              ),
            ),
            Row(
              mainAxisAlignment: detail3 != null ? MainAxisAlignment.spaceBetween: MainAxisAlignment.spaceAround,
              children: [
                detail1,
                SingleLine(
                  width: 1.w,
                  height: 20.h,
                  color: color.containerColors.pantoneBgColor,
                ),
                detail2,
                if (detail3 != null) ...[
                  SingleLine(
                    width: 1.w,
                    height: 20.h,
                    color: color.containerColors.pantoneBgColor,
                  ),
                  detail3!,
                ],
              ],
            )
          ],
        ),
      ),
    );
  }
}
