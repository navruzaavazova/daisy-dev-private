import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Один столбик графика: месяц, отдохнувшее время и «ёмкость» месяца —
/// высота светлой подложки, на фоне которой рисуется заливка.
class MonthlyRelaxedBar {
  const MonthlyRelaxedBar({
    required this.label,
    required this.minutes,
    required this.capacityMinutes,
  });

  final String label;
  final int minutes;
  final int capacityMinutes;
}

/// Карточка «Monthly Relaxed hours»: итог за период, прогресс к цели
/// и столбчатый график по месяцам.
///
/// Данных с бэка пока нет — если [bars] не передан, рисуются моки.
class MonthlyRelaxedHours extends StatelessWidget {
  const MonthlyRelaxedHours({
    super.key,
    this.bars,
    this.totalMinutes = 450,
    this.achievedHours = 24,
    this.goalHours = 65,
  });

  final List<MonthlyRelaxedBar>? bars;

  /// Итог, который показываем крупно слева.
  final int totalMinutes;

  /// Прогресс к цели: `24 hr/65 hr`.
  final int achievedHours;
  final int goalHours;


  static const _mockBars = <MonthlyRelaxedBar>[
    MonthlyRelaxedBar(label: 'Jan', minutes: 60, capacityMinutes: 150),
    MonthlyRelaxedBar(label: 'Feb', minutes: 132, capacityMinutes: 240),
    MonthlyRelaxedBar(label: 'Mar', minutes: 300, capacityMinutes: 330),
    MonthlyRelaxedBar(label: 'Apr', minutes: 90, capacityMinutes: 210),
    MonthlyRelaxedBar(label: 'May', minutes: 40, capacityMinutes: 130),
    MonthlyRelaxedBar(label: 'Jun', minutes: 120, capacityMinutes: 260),
    MonthlyRelaxedBar(label: 'Jul', minutes: 150, capacityMinutes: 320),
  ];

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final data = bars ?? _mockBars;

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
              locale.monthlyRelaxedHours,
              style: textStyle.body.sfRBody12.copyWith(
                color: colors.textColors.textGray600,
              ),
            ),
            Row(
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
                Text(
                  '$achievedHours ${locale.hr}/$goalHours ${locale.hr}',
                  style: textStyle.body.cDMBody14.copyWith(
                    color: colors.textColors.textDark200,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            _MonthlyBars(bars: data),
          ],
        ),
      ),
    );
  }
}

class _MonthlyBars extends StatelessWidget {
  const _MonthlyBars({required this.bars});

  final List<MonthlyRelaxedBar> bars;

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

    // Шкала общая для всех столбиков, иначе высоты между месяцами
    // не сравнить.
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
                          height:
                              chartHeight * bar.minutes.clamp(0, bar.capacityMinutes) / maxMinutes,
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
