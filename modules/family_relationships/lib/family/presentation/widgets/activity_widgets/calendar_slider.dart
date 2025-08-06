import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CalendarSlider extends StatelessWidget {
  final List<int> dates;
  final List<String> weekDays;
  final int selectedIndex;
  final Function(int) onDateSelected;
  final TextStyle textStyleActive;
  final TextStyle textStyleInActive;

  const CalendarSlider({
    super.key,
    required this.dates,
    required this.weekDays,
    required this.selectedIndex,
    required this.onDateSelected,
    required this.textStyleActive,
    required this.textStyleInActive,
  });

  EdgeInsets _getPaddingForIndex(int index) {
    if (index == 2) return EdgeInsets.only(left: 30.0.w);
    if (index == 3 || index == 4) return EdgeInsets.only(left: 32.0.w);
    if (index == 5) return EdgeInsets.only(left: 37.0.w, right: 5.w);
    if (index >= 1) return EdgeInsets.only(left: 30.0.w);
    return EdgeInsets.zero;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            45,
            (i) => Container(
              width: 1.w,
              height: 12.h,
              decoration: BoxDecoration(
                color: color.chartColors.white.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ),

        SizedBox(height: 14.h),

        // Dates and weekdays
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            children: List.generate(
              dates.length,
              (index) {
                final padding = _getPaddingForIndex(index);
                final isSelected = index == selectedIndex;

                return GestureDetector(
                  onTap: () => onDateSelected(index),
                  child: Padding(
                    padding: padding,
                    child: Column(
                      children: [
                        Text(
                          '${dates[index]}',
                          style:
                              isSelected ? textStyleActive : textStyleInActive,
                        ),
                        Text(
                          weekDays[index],
                          style:
                              isSelected ? textStyleActive : textStyleInActive,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
