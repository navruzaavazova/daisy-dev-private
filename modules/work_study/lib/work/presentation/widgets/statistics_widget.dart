import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class StatisticsWidget extends StatelessWidget {
  const StatisticsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<HarmonicBarData> bars = [
       HarmonicBarData(done: 2, total: 3),
    HarmonicBarData(done: 5, total: 5),
    HarmonicBarData(done: 6, total: 6),
    HarmonicBarData(done: 2, total: 5),
    HarmonicBarData(done: 2, total: 3),
    HarmonicBarData(done: 2, total: 2),
    HarmonicBarData(done: 1, total: 1),
    ];
    final globalMax =
        bars.map((b) => b.total!).reduce((a, b) => a > b ? a : b);
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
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
                total: 25,
                done: 20,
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
            child: WeekList(),
          ),
        ],
      ),
    );
  }
}
