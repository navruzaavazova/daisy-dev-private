import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class StatisticsLevel extends StatelessWidget {
  const StatisticsLevel(
      {super.key,
      required this.planned,
      required this.completed,
      required this.plannedCount,
      required this.completedCount,
      required this.isWeek});
  final List<int?> planned;
  final List<int?> completed;
  final int plannedCount;
  final int completedCount;
  final bool isWeek;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final barsCount = planned.length;

    final maxValue = [
      ...planned.whereType<int>(),
      ...completed.whereType<int>(),
    ].fold<int>(0, (a, b) => b > a ? b : a).toDouble();

    return Padding(
      padding: EdgeInsets.only(
        left: 14.w,
        right: 15.w,
        top: 18.h,
        bottom: 18.h,
      ),
      child: Column(
        spacing: 12.h,
        children: [
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${locale.statistics}:",
                    style: textStyle.body.sbBody14.copyWith(
                      color: color.textColors.textWhite,
                    ),
                  ),
                  Text(
                    "${locale.completed}/${locale.planned}:",
                    style: textStyle.body.rBody12.copyWith(
                      color: color.textColors.textDarkPastelGreen,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Text(
                "$completedCount/$plannedCount",
                style: textStyle.body.sbBody32.copyWith(
                  color: color.textColors.textDarkPastelGreen,
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(barsCount, (index) {
              final plannedValue = planned[index] ?? 0;
              final completedValue = completed[index] ?? 0;

              final plannedHeight =
                  maxValue == 0 ? 0.0 : (plannedValue / maxValue) * 60.h;
              final completedHeight =
                  maxValue == 0 ? 0.0 : (completedValue / maxValue) * 60.h;

              return _Bar(
                barWidth: isWeek ? 38.w : 4.5.w,
                plannedHeight: plannedHeight,
                completedHeight: completedHeight,
                color: color.button.bgPrimary,
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.plannedHeight,
    required this.completedHeight,
    required this.color,
    required this.barWidth,
  });

  final double plannedHeight;
  final double completedHeight;
  final Color color;
  final double barWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: barWidth,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Planned (нижний слой)
          Container(
            height: plannedHeight,
            decoration: BoxDecoration(
              color: color.withOpacity(0.4),
            ),
          ),
          // Completed (верхний слой)
          Container(
            height: completedHeight,
            decoration: BoxDecoration(
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
