import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class RememberBalanceWidget extends StatelessWidget {
  const RememberBalanceWidget({super.key});


  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final asset = Assets.icons;

    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {
        final activities = state.activities?.results ?? [];

        final totalAll = activities.length;
        final doneAll = activities
            .where((e) => ActionStatusEx.fromString(e.status).isCompleted)
            .length;

        int percent;
        if (totalAll == 0) {
          percent = 0;
        } else if (doneAll == 0) {
          // есть задачи, но нет выполненных → минимальный процент
          percent = 5;
        } else {
          percent = ((doneAll / totalAll) * 100).round();
        }

        return Column(
          spacing: 10.h,
          children: [
            GreenTopRectangle(
              color: color.containerColors.pastelBgColor,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 13.h,
                  left: 15.w,
                  right: 13.w,
                  bottom: 14.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8.h,
                  children: [
                    Text(
                      locale.rememberBalance,
                      style: textStyle.body.sbBody14,
                    ),
                    IconSliderTextRow(
                      icon: asset.workIcon.svg(width: 13.w, height: 11.h),
                      value: "$percent", // тут подставляем рассчитанный %
                      sliderBorderColor:
                          color.progressColors.darkIndicatorColor,
                      sliderFillColor: color.progressColors.darkIndicatorColor,
                      sliderBgColor: color.bgColors.transparent,
                      textStyle: textStyle.body.sbBody12,
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 17.w,
                right: 13.w,
                bottom: 14.h,
              ),
              child: Column(
                spacing: 10.h,
                children: [
                  IconSliderTextRow(
                    icon: asset.healthIcon.svg(
                      width: 13.w,
                      height: 11.h,
                    ),
                    value: "0",
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.homeIcon.svg(
                      width: 13.w,
                      height: 12.h,
                    ),
                    value: "0",
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.moneyIcon.svg(
                      width: 13.w,
                      height: 13.h,
                    ),
                    value: "0",
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.restIcon.svg(
                      width: 13.w,
                      height: 14.h,
                    ),
                    value: "0",
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
