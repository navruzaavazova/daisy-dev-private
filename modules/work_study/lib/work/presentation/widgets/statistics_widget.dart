import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:work_study/work_study.dart';

class StatisticsWidget extends StatefulWidget {
  const StatisticsWidget({super.key});

  @override
  State<StatisticsWidget> createState() => _StatisticsWidgetState();
}

class _StatisticsWidgetState extends State<StatisticsWidget> {
  late DateTime startDate;
  late DateTime endDate;
  @override
  initState() {
    super.initState();
    final now = DateTime.now();
    startDate = now.subtract(Duration(days: now.weekday - 1));
    endDate = startDate.add(const Duration(days: 6));

    context.read<DailyStatsBloc>().add(
          SetDailyStatsEvent(
            startTime: startDate,
            endTime: endDate,
            categoryId: 1,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return BlocBuilder<DailyStatsBloc, DailyStatsState>(
      builder: (context, state) {
        if (state.status.isSuccess) {
          final activities = state.dailyStats ?? [];

          final bars = activities.map((e) {
            return HarmonicBarData(
              done: e.completed,
              total: e.total,
            );
          }).toList();

          final days = activities.map((e) {
            return DateTime.parse(e.day); // ISO-строка в DateTime
          }).toList();

          final globalMax = bars.isEmpty
              ? 0
              : bars.map((b) => b.total).reduce((a, b) => a > b ? a : b);

          return Padding(
            padding: EdgeInsets.only(
              top: 7.h,
              left: 15.w,
              right: 9.w,
              bottom: 14.r,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TitleCompletedPlanned(
                      title: locale.statics,
                      completed: locale.completed,
                      planned: locale.planned,
                      subtitleColor: color.textColors.textDarkPastelGreen,
                    ),
                    TotalDone(
                      color: color.containerColors.pastelBgColor,
                      textStyle: textStyle.body.sbBody32,
                      total: bars.fold<int>(0, (a, b) => a + b.total),
                      done: bars.fold<int>(0, (a, b) => a + b.done),
                    )
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(
                    right: 4.w,
                    top: 22.h,
                    bottom: 9.h,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: bars
                        .map(
                          (bar) => WorkHarmonicBar(
                            data: WorkBarData(
                              done: bar.done,
                              total: bar.total,
                              globalMax: globalMax,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 9.w, right: 15.w),
                  child: WeekList(
                    startDayIndex: days.first.weekday % 7, // начинаем с minDate
                  ),
                ),
              ],
            ),
          );
        }
        return Padding(
          padding: EdgeInsets.only(
            top: 40.h,
            left: 20.w,
            right: 20.w,
            bottom: 10.r,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              return Shimmer.fromColors(
                baseColor:
                    color.containerColors.pantoneBgColor.withValues(alpha: 0.4),
                highlightColor:
                    color.containerColors.bgColor.withValues(alpha: 0.4),
                child: Container(
                  height: 110.h,
                  width: 35.w,
                  decoration: BoxDecoration(
                    color: color.containerColors.pastelBgColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6.r),
                      topRight: Radius.circular(6.r),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
