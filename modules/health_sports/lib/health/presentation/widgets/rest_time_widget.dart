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
                  ClockFace(
                    hour: '01',
                    minute: '31',
                    seconds: '25',
                    textStyle: textStyle.body.sbBody32.copyWith(
                      color: color.textColors.textDarkPastelGreen,
                    ),
                  ),
                  Text(
                    locale.timerPerDay,
                    style: textStyle.body.rBody9,
                  ),
                ],
              ),
              SizedBox(
                height: 5.h,
              ),
              ActivityTimeContainer(
                firstText: '95',
                secondText: 'B/M',
                icon: asset.heartIcon.svg(
                  width: 10.w,
                  height: 9.h,
                ),
              ),
              ActivityTimeContainer(
                firstText: '2560',
                secondText: 'STEPS',
                icon: asset.walkIcon.svg(
                  width: 10.w,
                  height: 9.h,
                ),
              ),
              ActivityTimeContainer(
                firstText: '365',
                secondText: 'KCAL',
                icon: asset.kcalIcon.svg(
                  width: 10.w,
                  height: 9.h,
                ),
              ),
              ActivityTimeContainer(
                firstText: '6',
                secondText: 'H',
                thirdText: '20',
                fourthText: 'M',
                icon: asset.sleepIcon.svg(
                  width: 10.w,
                  height: 9.h,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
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
              Padding(
                padding: EdgeInsets.only(
                  top: 4.h,
                  bottom: 6.h,
                ),
                child: Row(
                  children: [
                    SmallCircle(
                      color: color.progressColors.highColor,
                      width: 3.w,
                      height: 3.h,
                    ),
                    Text(
                      locale.todayActivity,
                      style: textStyle.body.rBody9,
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    SmallCircle(
                      color: color.progressColors.liteIndicatorColor,
                      width: 3.w,
                      height: 3.h,
                    ),
                    Text(
                      locale.yesterdayActivity,
                      style: textStyle.body.rBody9,
                    ),
                  ],
                ),
              ),
              CommonContainer(
                width: 158.w,
                borderRadius: 15.r,
                borderColor: color.containerColors.greenBorderColor.withValues(
                  alpha: 0.7,
                ),
                bgColor: color.containerColors.pantoneBgColor,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 17.h,
                    left: 13.w,
                    right: 13.w,
                    bottom: 20.h,
                  ),
                  child: Text(
                    'Today you were active for 96 minutes - that\'s more than in the previous 3 days! Great progress!',
                    style: textStyle.body.rBody12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
