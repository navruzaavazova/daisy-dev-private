import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Секция «Finance»: общий прогресс накоплений, суммы и список целей.
///
/// Цели приходят динамическим списком, как и круги общения, но рисуются не
/// парами, а во всю ширину — см. [FinanceGoalCard].
class FinanceOverviewSection extends StatelessWidget {
  const FinanceOverviewSection({super.key, this.finance});

  final FinanceReportModel? finance;


  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;
    final image = Assets.images;


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionTitle(image: image.finance, title: locale.finance),
        SizedBox(height: 12.h),
        OverviewHeadlineValue(
          // Средний прогресс по целям. Отношение накопленного к цели бэкенд
          // считает отдельно — оно уходит в бар ниже.
          value: OverviewFormatters.number(finance?.overallProgressPercentage),
          caption: locale.saved,
        ),
        SizedBox(height: 16.h),
        OverviewStatRow(
          left: RelaxCard(
            title: locale.savedAmount,
            value: OverviewFormatters.money(finance?.totalCurrentAmount),
            bgColor: color.containerColors.mint200,
            icon: icon.moneyIcon.svg(
              color: color.bgColors.bgBlack,
            ),
          ),
          right: RelaxCard(
            title: locale.targetAmount,
            value: OverviewFormatters.money(finance?.totalTargetAmount),
            bgColor: color.containerColors.sky,
            icon: icon.moneyIcon.svg(
              color: color.bgColors.bgBlack,
            ),
          ),
        ),
        SizedBox(height: 12.h),


        // Целей нет — заголовок над пустотой выглядел бы как незагрузившийся
        // блок, поэтому прячем его вместе со списком.

      ],
    );
  }
}
