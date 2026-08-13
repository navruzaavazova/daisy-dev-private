import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Большая карточка здоровья: общий процент и график динамики по месяцам.
class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({
    super.key,
    required this.percent,
    required this.values,
    required this.labels,
    this.onMenuTap,
  });

  final String percent;

  /// Точки графика — нормализуются самим [LineAreaChart].
  final List<double> values;
  final List<String> labels;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final icon = Assets.icons;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 16.h),
      decoration: BoxDecoration(
        color: color.bgColors.bgSub,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  locale.overallHealth,
                  style: textStyle.body.cDMBody16.copyWith(
                    color: color.textColors.textSub600,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onMenuTap,
                behavior: HitTestBehavior.opaque,
                child: icon.workThreeDots.svg(width: 20.w, height: 20.w),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          StatValue(
            value: percent,
            unit: '%',
            unitStyle: textStyle.body.oRBody14,
            valueStyle: textStyle.body.oRBody32.copyWith(
              fontSize: 64.sp,
            ),
          ),
          SizedBox(height: 16.h),
          LineAreaChart(
            values: values,
            labels: labels,
            lineColor: color.textColors.textGreen300,
          ),
        ],
      ),
    );
  }
}
