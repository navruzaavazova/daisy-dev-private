import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Секция «Health»: карточка общего показателя и две плитки дневных метрик.
class HealthOverviewSection extends StatelessWidget {
  const HealthOverviewSection({super.key, this.health});

  final HealthReportModel? health;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;
    final image = Assets.images;

    final chart = HealthChartData.fromHistory(health?.history ?? const []);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionTitle(image: image.heart, title: locale.health),
        SizedBox(height: 16.h),
        HealthScoreCard(
          // Общий процент здоровья бэкенд пока не считает и всегда отдаёт
          // `null`, так что здесь до поры всегда ноль.
          percent: OverviewFormatters.number(health?.overallHealthPercentage),
          values: chart.values,
          labels: chart.labels,
        ),
        SizedBox(height: 12.h),
        OverviewStatRow(
          left: HealthCard(
            title: locale.drinkWater,
            // Вода на бэкенде тоже не реализована — на то и `pending` в
            // юните, иначе ноль читался бы как «сегодня не пил».
            value: OverviewFormatters.number(health?.drinkWater, decimals: 1),
            unit: locale.pending,
            bgColor: color.containerColors.lavender,
            icon: icon.icBlood.svg(),
          ),
          right: HealthCard(
            title: locale.caloriesToday,
            value: OverviewFormatters.number(health?.caloriesToday),
            unit: locale.kcal,
            bgColor: color.containerColors.mint200,
            icon: icon.icDumbbell.svg(),
          ),
        ),
      ],
    );
  }
}
