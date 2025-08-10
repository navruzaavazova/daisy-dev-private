import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureDashboard extends StatelessWidget {
  const LeisureDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.only(
        top: 13.h,
        bottom: 15.h,
        left: 12.w,
        right: 12.w,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            spacing: 5.h,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.restTime,
                    style: textStyle.body.sbBody14,
                  ),
                  ClockFace(
                    hour: '24',
                    minute: '12',
                    seconds: '39',
                    textStyle: textStyle.body.sbBody32.copyWith(
                      color: color.textColors.textDarkPastelGreen,
                    ),
                  ),
                ],
              ),
              CommonContainer(
                width: 158.w,
                borderRadius: 15.r,
                borderColor: color.containerColors.greenBorderColor.withValues(
                  alpha: 0.7,
                ),
                bgColor: color.containerColors.pantoneBgColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 16.h,
                  ),
                  child: Text(
                    'It seems like you spend a lot of time in front of the screen... Do you want to balance it out?',
                    style: textStyle.body.rBody12,
                  ),
                ),
              ),
            ],
          ),
          Column(
            spacing: 6.h,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 3.h,
                  bottom: 11.h,
                ),
                child: CustomSegmentedControl(
                  width: 158.w,
                  segment1: locale.week,
                  segment2: locale.month,
                  onSegmentChosen: (value) {},
                  height: 20.h,
                ),
              ),
              LeisureDashActivity(
                title: '${locale.passive} ${locale.rest}',
                hour: '14',
                minute: '12',
                seconds: '15',
              ),
              LeisureDashActivity(
                title: '${locale.active} ${locale.rest}',
                hour: '14',
                minute: '12',
                seconds: '15',
              ),
              LeisureDashActivity(
                title: locale.hobbies,
                hour: '14',
                minute: '12',
                seconds: '15',
              ),
              LeisureDashActivity(
                title: locale.dailyTasks,
                hour: '14',
                minute: '12',
                seconds: '15',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
