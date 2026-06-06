import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import '../bloc/work_week_stats_cubit.dart';
import 'work_bars.dart';

/// Horizontally pageable week strip. Each page is one Monday→Sunday week; the
/// [PageController] is owned by the screen so it can jump to a specific week
/// when the user picks a date from the calendar. Pages are infinite in both
/// directions (no `itemCount`), centered on [basePage] / [baseMonday].
class WeekPager extends StatelessWidget {
  const WeekPager({
    super.key,
    required this.controller,
    required this.basePage,
    required this.baseMonday,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onWeekChanged,
  });

  final PageController controller;
  final int basePage;
  final DateTime baseMonday;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;

  /// Fires the Monday of the week that scrolled into view.
  final ValueChanged<DateTime> onWeekChanged;

  DateTime _weekStartForPage(int page) => DateTime(
        baseMonday.year,
        baseMonday.month,
        baseMonday.day + 7 * (page - basePage),
      );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112.h,
      child: BlocBuilder<WorkWeekStatsCubit, WorkWeekStatsState>(
        builder: (context, state) {
          return PageView.builder(
            controller: controller,
            onPageChanged: (page) => onWeekChanged(_weekStartForPage(page)),
            itemBuilder: (context, page) {
              final weekStart = _weekStartForPage(page);
              // Inset each page so the first/last bars aren't flush to the
              // edge — otherwise adjacent weeks' end/start bars touch and look
              // "tied together" mid-swipe.
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: WeekStrip(
                  weekStart: weekStart,
                  selectedDay: selectedDay,
                  stats: state.weeks[weekStart],
                  onDaySelected: onDaySelected,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
