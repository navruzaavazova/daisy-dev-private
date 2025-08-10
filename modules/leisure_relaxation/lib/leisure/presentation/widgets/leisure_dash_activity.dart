import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LeisureDashActivity extends StatelessWidget {
  const LeisureDashActivity({
    super.key,
    required this.title,
    required this.hour,
    required this.minute,
    required this.seconds,
  });
  final String title;
  final String hour;
  final String minute;
  final String seconds;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: 158.w,
      borderRadius: 19.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.pastelBgColor.withValues(
        alpha: 0.3,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: 5.h, bottom: 5.h, left: 5.w, right: 13.w,

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommonContainer(
              borderRadius: 19.r,
              borderColor: color.containerColors.greenBorderColor,
              bgColor: color.containerColors.pastelBgColor,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 3.h,
                  horizontal: 7.w,
                ),
                child: Text(
                  title,
                  style: textStyle.body.sbBody9,
                ),
              ),
            ),
            ClockFace(
              hour: hour,
              minute: minute,
              seconds: seconds,
              textStyle: textStyle.body.sbBody14,
            ),
          ],
        ),
      ),
    );
  }
}
