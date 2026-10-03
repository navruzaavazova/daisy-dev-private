import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    super.key,
    required this.currentMonth,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onShowMonthYearPicker,
    this.isYearPickerVisible = false,
  });
  final DateTime currentMonth;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final VoidCallback onShowMonthYearPicker;

  /// В режиме выбора года стрелки месяцев гасим (без потери места, чтобы
  /// хедер не прыгал), а шеврон у заголовка разворачиваем вверх.
  final bool isYearPickerVisible;

  static const _animationDuration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    return Row(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onShowMonthYearPicker,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                Formatter.mmmmYYDateFormat.format(
                  currentMonth,
                ),
                style: textStyle.body.cDMBody16,
              ),
              SizedBox(width: 4.w),
              AnimatedRotation(
                turns: isYearPickerVisible ? -0.25 : 0.25,
                duration: _animationDuration,
                child: icon.chevronRight.svg(
                  width: 16.w,
                  height: 16.h,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        IgnorePointer(
          ignoring: isYearPickerVisible,
          child: AnimatedOpacity(
            opacity: isYearPickerVisible ? 0 : 1,
            duration: _animationDuration,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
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
            ),
          ),
        ),
      ],
    );
  }
}
