import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TodayRow extends StatelessWidget {
  const TodayRow({
    super.key,
    required this.title,
    required this.tapPlus,
    required this.tapCalendar,
  });

  /// Header label — "Today" when the selected day is today, otherwise the
  /// selected date (e.g. "12th Jan, Tue").
  final String title;
  final VoidCallback tapPlus;
  final VoidCallback tapCalendar;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: textStyle.body.cDSBBody21,
          ),
        ),
        GestureDetector(
          onTap: tapPlus,
          child: CommonContainer(
            width: 35.w,
            height: 35.h,
            borderRadius: 23,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.all(9),
              child: asset.workAddPlus.svg(
                width: 15.8.w,
                height: 15.8.h,
              ),
            ),
          ),
        ),
        SizedBox(width: 11.w),
        GestureDetector(
          onTap: tapCalendar,
          child: CommonContainer(
            width: 35.w,
            height: 35.h,
            borderRadius: 23,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.all(9),
              child: asset.workCalendar.svg(
                width: 15.8.w,
                height: 15.8.h,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
