import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Один столбик графика: день недели, отдохнувшее время и «ёмкость» дня —
/// высота светлой подложки, на фоне которой рисуется заливка.
class WeeklyRelaxedBar {
  const WeeklyRelaxedBar({
    required this.label,
    required this.minutes,
    required this.capacityMinutes,
  });

  final String label;
  final int minutes;
  final int capacityMinutes;
}

/// Карточка «Weekly Relaxed hours»: итог за неделю, прогресс к недельной цели
/// и столбчатый график по дням.
class WeeklyRelaxedHours extends StatelessWidget {
  const WeeklyRelaxedHours({
    super.key,
    required this.bars,
    required this.totalMinutes,
    this.achievedHours,
    this.goalHours,
    this.onGoalTap,
  });

  final List<WeeklyRelaxedBar> bars;

  /// Итог, который показываем крупно слева.
  final int totalMinutes;

  /// Прогресс к цели: `24 hr/65 hr`. Если недельной цели нет — вместо него
  /// показываем «Set goal», иначе тапать не по чему.
  final int? achievedHours;
  final int? goalHours;

  /// Открывает шит цели. Тап ловит вся строка шапки.
  final VoidCallback? onGoalTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final achieved = achievedHours;
    final goal = goalHours;
    final hasGoal = achieved != null && goal != null;

    return CommonContainer(
      borderRadius: 20.r,
      bgColor: colors.containerColors.gray50,
      borderColor: colors.colorTransparent.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              locale.weeklyRelaxedHours,
              style: textStyle.body.sfRBody12.copyWith(
                color: colors.textColors.textGray600,
              ),
            ),
            GestureDetector(
              onTap: onGoalTap,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RichText(
                    text: TextSpan(
                      style: textStyle.body.cDSBBody18.copyWith(
                        color: colors.textColors.textDark200,
                        fontSize: 16.sp,
                      ),
                      children: [
                        TextSpan(text: '${totalMinutes ~/ 60}'),
                        TextSpan(
                          text: locale.hR,
                          style: textStyle.body.cDRBody10.copyWith(
                            color: colors.textColors.textDark200,
                            fontSize: 12.sp,
                          ),
                        ),
                        TextSpan(text: ' ${totalMinutes % 60}'),
                        TextSpan(
                          text: locale.mIN,
                          style: textStyle.body.cDRBody10.copyWith(
                            color: colors.textColors.textDark200,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasGoal || onGoalTap != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          hasGoal ? '$achieved ${locale.hr}/$goal ${locale.hr}' : locale.setGoal,
                          style: textStyle.body.cDMBody14.copyWith(
                            color: hasGoal ? colors.textColors.textDark200 : colors.textColors.textGray600,
                          ),
                        ),
                        // Карандаш — как у имени в профиле: подсказывает, что
                        // по строке можно тапнуть и когда цель уже стоит.
                        if (onGoalTap != null) ...[
                          SizedBox(width: 6.w),
                          Icon(
                            Icons.edit_outlined,
                            size: 18.w,
                            color: colors.textColors.textGray600,
                          ),
                        ],
                      ],
                    ),
                ],
              ),
            ),
            if (bars.isNotEmpty) ...[
              SizedBox(height: 12.h),
              _WeeklyBars(bars: bars),
            ],
          ],
        ),
      ),
    );
  }
}

class _WeeklyBars extends StatelessWidget {
  const _WeeklyBars({required this.bars});

  final List<WeeklyRelaxedBar> bars;

  static const double _chartHeight = 128;
  static const double _barWidth = 40;
  static const double _barRadius = 12;

  /// «1h 30m» / «5h» / «40m» — как на макете, без нулевых частей.
  String _durationLabel(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final colors = context.themes.colors;

    // Шкала общая для всех столбиков, иначе высоты между днями не сравнить.
    final maxMinutes = bars
        .map((b) => b.capacityMinutes > b.minutes ? b.capacityMinutes : b.minutes)
        .fold<int>(1, (a, b) => a > b ? a : b);
    final chartHeight = _chartHeight.h;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final bar in bars)
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: chartHeight,
                  width: _barWidth.w,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: chartHeight * bar.capacityMinutes / maxMinutes,
                      decoration: BoxDecoration(
                        color: colors.button.tertiary100,
                        borderRadius: BorderRadius.circular(_barRadius.r),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: chartHeight * bar.minutes.clamp(0, bar.capacityMinutes) / maxMinutes,
                          decoration: BoxDecoration(
                            color: colors.button.tertiary300,
                            borderRadius: BorderRadius.circular(_barRadius.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Text(
                  bar.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.sfRBody11.copyWith(
                    color: colors.textColors.textSub600,
                  ),
                ),
                Text(
                  _durationLabel(bar.minutes),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.sfSBBody12.copyWith(
                    fontSize: 10.sp,
                    color: colors.textColors.textGrey500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
