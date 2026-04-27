import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    super.key,
    required this.title,
    required this.duration,
    required this.category,
    required this.status,
    required this.toEditRemoveEvent,
    required this.endDate,
    required this.editRemove,
    required this.endTime,
  });
  final String title;
  final String duration;
  final String category;
  final String status;
  final String editRemove;
  final DateTime endDate;
  final String endTime;
  final VoidCallback toEditRemoveEvent;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Padding(
      padding: EdgeInsetsGeometry.only(
        top: 7.h,
        bottom: 12.h,
        left: 14.w,
        right: 14.w,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 130.w,
                height: 20.h,
                child: Marquee(
                  text:
                      "$category, ${Formatter.shortDateFormat.format(endDate)}",
                  style: textStyle.body.sbBody12,
                  scrollAxis: Axis.horizontal,
                  blankSpace: 20.0,
                  velocity: 30.0,
                  pauseAfterRound: Duration(seconds: 3),
                  startPadding: 10.0,
                  accelerationDuration: Duration(seconds: 1),
                  decelerationDuration: Duration(milliseconds: 500),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 3.h,
                  bottom: 5.h,
                ),
                child: SizedBox(
                  width: 120.w,
                  height: 20.h,
                  child: Marquee(
                    text: title,
                    style: textStyle.body.sbBody16.copyWith(
                      color: color.textColors.textDarkPastelGreen,
                    ),
                    scrollAxis: Axis.horizontal,
                    blankSpace: 20.0,
                    velocity: 30.0,
                    pauseAfterRound: Duration(seconds: 3),
                    startPadding: 10.0,
                    accelerationDuration: Duration(seconds: 1),
                    decelerationDuration: Duration(milliseconds: 500),
                  ),
                ),
              ),
              Text(
                status,
                style: textStyle.body.rBody12,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 7.h,
            children: [
              Text(
                Formatter.cutAfterDot(duration),
                style: textStyle.body.sbBody32.copyWith(
                  fontSize: duration.length > 8
                      ? 24
                      : textStyle.body.sbBody32.fontSize,
                  color: color.textColors.textDarkPastelGreen,
                ),
              ),
              GestureDetector(
                onTap: toEditRemoveEvent,
                child: Text(
                  editRemove,
                  style: textStyle.body.rBody12.copyWith(
                    color: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                    decoration: TextDecoration.underline,
                    decorationColor: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
