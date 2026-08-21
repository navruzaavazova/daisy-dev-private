import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:reports/reports.dart';

/// Секция «Relaxation»: общий процент, две узкие плитки времени, блок
/// сэкономленных часов и четыре плитки активностей.
class RelaxationOverviewSection extends StatelessWidget {
  const RelaxationOverviewSection({
    super.key,
    this.relaxation,
    this.periodEnd,
  });

  final RelaxationReportModel? relaxation;

  /// Конец периода — только для подписи под блоком сэкономленных часов.
  /// `null` на `overall`, где границ периода нет.
  final DateTime? periodEnd;

  static final DateFormat _asOfFormat = DateFormat('d MMM, HH:mm');

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;
    final image = Assets.images;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionTitle(image: image.relax, title: locale.relaxation, ),
        SizedBox(height: 12.h),
        OverviewHeadlineValue(
          value: OverviewFormatters.number(relaxation?.relaxationPercentage),
          caption: locale.relaxed,
        ),
        SizedBox(height: 16.h),
        OverviewStatRow(
          height: 96.h,
          left: RelaxTimeCard(
            title: locale.productiveTimeOfDay,
            bgColor: color.containerColors.sage,
            durations: OverviewFormatters.durationsFromMinutes(
              relaxation?.productiveTimeMinutes,
              locale,
            ),
          ),
          right: RelaxTimeCard(
            title: locale.leisureTimeOfDay,
            bgColor: color.containerColors.olive,
            // Составное время: два числа со своими единицами, поэтому одной
            // парой value + unit тут не обойтись.
            durations: OverviewFormatters.durationsFromMinutes(
              relaxation?.leisureTimeMinutes,
              locale,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        // График здесь остаётся статичной картинкой из макета — динамическими
        // становятся только цифры над ней.
        SaveTimeGraphs(
          savedTime: OverviewFormatters.signed(relaxation?.savedHours),
          savedLabel: locale.saved,
          unit: locale.hours,
          // `null` прокидываем как есть: карточка сама прячет бейдж, когда
          // сравнивать не с чем.
          percentage: relaxation?.savedHoursChangePercentage == null
              ? null
              : OverviewFormatters.signed(
                  relaxation?.savedHoursChangePercentage,
                ),
          asOfText: locale.savedHoursAsOf(
            periodEnd == null
                ? locale.savedHoursAllTime
                : _asOfFormat.format(periodEnd!),
          ),
        ),
        SizedBox(height: 12.h),
        OverviewStatRow(
          left: RelaxCard(
            title: locale.productiveTime,
            value: OverviewFormatters.compactNumber(
              relaxation?.productiveTimeMinutes,
            ),
            unit: locale.unitMins,
            bgColor: color.containerColors.lavender,
            icon: icon.icFire2.svg(
              color: color.bgColors.bgBlack
            ),
          ),
          right: RelaxCard(
            title: locale.activeHours,
            value: OverviewFormatters.compactNumber(relaxation?.activeHours),
            unit: locale.unitHour,
            bgColor: color.containerColors.sky,
            icon: icon.walkIcon.svg(
              color: color.bgColors.bgBlack
            ),
          ),
        ),
        SizedBox(height: 12.h),
        OverviewStatRow(
          left: RelaxCard(
            title: locale.dailyActivities,
            value: OverviewFormatters.compactNumber(
              relaxation?.dailyActivitiesMinutes,
            ),
            unit: locale.unitMins,
            bgColor: color.containerColors.olive,
            icon: icon.icYoga.svg(),
          ),
          right: RelaxCard(
            title: locale.hobbies,
            value: OverviewFormatters.compactNumber(
              relaxation?.hobbiesMinutes,
            ),
            unit: locale.unitMins,
            bgColor: color.containerColors.sage,
            icon: icon.book.svg(),
          ),
        ),
      ],
    );
  }
}
