import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../bloc/work_week_stats_cubit.dart';

/// One Monday→Sunday week of day bars. Driven entirely by props so the parent
/// [PageView] can recycle it as the user scrolls between weeks. Each bar is
/// filled to `completed / total` for that day; a fully-completed day shows the
/// `✓✓` icon instead of a percentage.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.weekStart,
    required this.selectedDay,
    required this.stats,
    required this.onDaySelected,
  });

  /// Monday of the week, at local midnight.
  final DateTime weekStart;
  final DateTime selectedDay;
  final WeekStats? stats;
  final ValueChanged<DateTime> onDaySelected;

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final loading = stats?.loading ?? false;
    final days = List<DateTime>.generate(
      7,
      (i) => DateTime(weekStart.year, weekStart.month, weekStart.day + i),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days.map((day) {
        final stat = stats?.byDay[DateTime(day.year, day.month, day.day)];
        final total = stat?.total ?? 0;
        final progress = total > 0 ? stat!.completed / total : 0.0;
        return WorkBar(
          day: DateFormat('E').format(day).substring(0, 1),
          value: day.day.toString(),
          progress: progress,
          isLoading: loading && stat == null,
          isSelected: _sameDay(day, selectedDay),
          onTap: () => onDaySelected(day),
        );
      }).toList(),
    );
  }
}

class WorkBar extends StatelessWidget {
  const WorkBar({
    super.key,
    required this.day,
    required this.value,
    required this.progress,
    required this.onTap,
    required this.isSelected,
    this.isLoading = false,
  });

  final String day;
  final String value;
  final double progress;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback onTap;

  String get progressText => '${(progress * 100).toStringAsFixed(0)}%';

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final icon = Assets.icons;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 35.w,
            height: 74.h,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4F3),
              borderRadius: BorderRadius.circular(999),
              border: isSelected
                  ? Border.all(color: const Color(0xFF198A43), width: 1)
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: progress.clamp(0.0, 1.0),
                      widthFactor: 1,
                      child: Container(color: const Color(0xFFBDECCB)),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          day,
                          style: textStyle.body.sfLBody12.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          value,
                          style: textStyle.body.sfSBBody12.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        // Bottom label: blank while the week's stats are loading (so we don't
        // flash a misleading "0%"), the ✓✓ icon when the day is fully done,
        // otherwise the completion percentage.
        if (isLoading)
          SizedBox(height: 14.h)
        else if (progress >= 1.0)
          icon.workCheckDouble.svg(width: 14.w, height: 14.h)
        else
          Text(progressText, style: textStyle.body.sfMBody10),
      ],
    );
  }
}
