import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    super.key,
    required this.currentMonth,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onShowMonthYearPicker,
  });
  final DateTime currentMonth;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final VoidCallback onShowMonthYearPicker;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    return Row(
      children: [
        Text(
          Formatter.mmmmYYDateFormat.format(
            currentMonth,
          ),
          style: textStyle.body.cDMBody16,
        ),
        SizedBox(width: 7.w),
        icon.workChevronDown.svg(
          width: 16.w,
          height: 16.h,
        ),
        Spacer(),
        GestureDetector(
          onTap: onPreviousMonth,
          child: icon.chevronLeft.svg(
            width: 20.w,
            height: 20.h,
          ),
        ),
        SizedBox(width: 16.w),
        GestureDetector(
          onTap: onNextMonth,
          child: icon.chevronRight.svg(
            width: 20.w,
            height: 20.h,
          ),
        ),
      ],
    );
  }
}
