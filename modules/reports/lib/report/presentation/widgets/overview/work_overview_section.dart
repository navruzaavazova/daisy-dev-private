import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Секция «Work»: две плитки итогов.
///
/// Период здесь не выбирается — переключатель живёт над всеми секциями, потому
/// что задаёт окно сразу для всех категорий.
class WorkOverviewSection extends StatelessWidget {
  const WorkOverviewSection({super.key, this.work});

  /// `null` — данных ещё нет, плитки показывают нули.
  final WorkReportModel? work;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;
    final image = Assets.images;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionTitle(image: image.work, title: locale.work),
        SizedBox(height: 16.h),
        OverviewStatRow(
          left: WorkCard(
            title: locale.completionPercent,
            value: OverviewFormatters.number(
              work?.completionPercentage,
              decimals: 2,
            ),
            bgColor: color.containerColors.mint200,
            icon: icon.icComplete.svg(
              color: color.bgColors.bgBlack
            ),
          ),
          right: WorkCard(
            title: locale.plannedVsCompleted,
            value: OverviewFormatters.number(work?.plannedCount),
            // Второе число живёт в unit: у плитки одна крупная цифра, а
            // «/ 80» — приписка к ней.
            unit: '/ ${OverviewFormatters.number(work?.completedCount)}',
            bgColor: color.button.orangeDash,
            icon: icon.icBlood.svg(),
          ),
        ),
      ],
    );
  }
}
