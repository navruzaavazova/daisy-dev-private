import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class RestTimeWidget extends StatelessWidget {
  const RestTimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ActivityBarData> bars = [
      ActivityBarData(
        done: 2,
        total: 3,
        iconName: Assets.icons.heartIcon.svg(),
      ),
      ActivityBarData(
        done: 5,
        total: 5,
        iconName: Assets.icons.walkIcon.svg(),
      ),
      ActivityBarData(
        done: 3,
        total: 6,
        iconName: Assets.icons.kcalIcon.svg(),
      ),
      ActivityBarData(
        done: 2,
        total: 4,
        iconName: Assets.icons.sleepIcon.svg(),
      ),
    ];
    final globalMax = bars.map((b) => b.total).reduce((a, b) => a > b ? a : b);
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return Padding(
      padding: EdgeInsets.only(
        left: 12.w,
        right: 12.w,
        top: 13.h,
        bottom: 15.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            spacing: 6.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${locale.activity}:',
                    style: textStyle.body.sbBody14,
                  ),
                 //Clock face
                 ActivtyTime(),
                  Text(
                    locale.timerPerDay,
                    style: textStyle.body.rBody9,
                  ),
                ],
              ),
              SizedBox(
                height: 5.h,
              ),
              HealthRecordsStats(),

            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 10.h,
            children: [
              SizedBox(
                height: 84.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10.w,
                  children: bars.map(
                    (bar) {
                      return IconBar(
                        icon: bar.iconName,
                        done: bar.done,
                        total: bar.total,
                        globalMax: globalMax,
                      );
                    },
                  ).toList(),
                ),
              ),

              HealthAiRecommendation(),
            ],
          ),
        ],
      ),
    );
  }
}
