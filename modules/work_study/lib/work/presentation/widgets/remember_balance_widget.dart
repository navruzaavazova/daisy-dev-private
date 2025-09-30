import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class RememberBalanceWidget extends StatefulWidget {
  const RememberBalanceWidget({super.key});

  @override
  State<RememberBalanceWidget> createState() => _RememberBalanceWidgetState();
}

class _RememberBalanceWidgetState extends State<RememberBalanceWidget> {
  @override
  initState() {
    super.initState();
    context.read<BalanceStatsBloc>().add(
          SetBalanceStatsEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final asset = Assets.icons;

    return BlocBuilder<BalanceStatsBloc, BalanceStatsState>(
      builder: (context, state) {
        if (state.status.isSuccess) {}
        final workPercentage = state.balanceStats ?? [];
        double getPercentage(int categoryId) {
          return workPercentage
              .firstWhere(
                (e) => e.categoryId == categoryId,
                orElse: () => BalanceStatsResponseModel(
                  categoryId: categoryId,
                  categoryName: '',
                  plannedHours: 0,
                  actualHours: 0,
                  difference: 0,
                  percentage: 0,
                  balanceStatus: '',
                  startTime: '',
                  endTime: '',
                ),
              )
              .percentage;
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
                      value:
                          getPercentage(1).toStringAsFixed(0),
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
                    value:  getPercentage(2).toStringAsFixed(0),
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
                    value:  getPercentage(3).toStringAsFixed(0),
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
