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
  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {
        if (state.status.isSuccess) {
          final activities = state.activities?.results ?? [];

          late final List<DateTime> days;
          late final List<HarmonicBarData> bars;
          late final int globalMax;

          if (activities.isEmpty) {
            final now = DateTime.now();
            days = List.generate(
              7,
              (i) => DateTime(now.year, now.month, now.day + i),
            );
            bars = List.generate(7, (_) => HarmonicBarData(done: 0, total: 0));
            globalMax = 0;
          } else {
            final allDates = activities
              ..sort((a, b) => a.startTime.compareTo(b.startTime));
            final minDate = allDates.first.startTime;
            days = List.generate(
              7,
              (i) => DateTime(minDate.year, minDate.month, minDate.day + i),
            );

            bars = days.map((day) {
              final activitiesToday = activities.where((e) {
                return e.startTime.isBefore(day.add(const Duration(days: 1))) &&
                    e.endTime.isAfter(day);
              }).toList();

              final total = activitiesToday.length;
              final done = activitiesToday
                  .where((e) => ActionStatusEx.fromString(e.status).isCompleted)
                  .length;

              return HarmonicBarData(done: done, total: total);
            }).toList();

            globalMax =
                bars.map((b) => b.total).reduce((a, b) => a > b ? a : b);
          }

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
                baseColor: color.containerColors.pantoneBgColor.withValues(alpha: 0.4),
                highlightColor: color.containerColors.bgColor.withValues(alpha: 0.4),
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
