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
  void initState() {
    super.initState();
    context.read<BalanceStatsBloc>().add(SetBalanceStatsEvent(period: 'week'));
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final asset = Assets.icons;

    return BlocBuilder<BalanceStatsBloc, BalanceStatsState>(
      builder: (context, state) {
        if (state.status.isLoading) {
          return Center(child: CircularProgressIndicator(
            color: color.button.bgSecondary
          ));
        }

        final balanceStats = state.balanceStats; // теперь это объект с period и data
        if (balanceStats == null || balanceStats.data.isEmpty) {
          return Center(
            child: Text(
              "No balance data available",
              style: textStyle.body.sbBody14.copyWith(
                color: color.textColors.textHintOldSilver,
              ),
            ),
          );
        }

        // Получаем список категорий
        final categories = balanceStats.data;

        double getPercentage(String slug) {
          final category = categories.firstWhere(
            (e) => e.categorySlug == slug,
            orElse: () => BalanceStatsResponseModel(
              categoryId: 0,
              categoryName: '',
              categorySlug: slug,
              plannedHours: 0,
              actualHours: 0,
              plannedDuration: '',
              actualDuration: '',
              difference: 0,
              percentage: 0,
              balanceStatus: '',
              subcategories: [],
              period: '',
              startDate: '',
              endDate: '',
            ),
          );
          return category.percentage;
        }

        return Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхний прямоугольник
            GreenTopRectangle(
              color: color.containerColors.pastelBgColor,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8.h,
                  children: [
                    Text(
                      '${locale.rememberBalance} (${balanceStats.period.toUpperCase()})',
                      style: textStyle.body.sbBody14,
                    ),
                    IconSliderTextRow(
                      icon: asset.workIcon.svg(width: 13.w, height: 11.h),
                      value: getPercentage('work-study').toStringAsFixed(0),
                      sliderBorderColor:
                          color.progressColors.darkIndicatorColor,
                      sliderFillColor: color.progressColors.darkIndicatorColor,
                      sliderBgColor: color.bgColors.transparent,
                      textStyle: textStyle.body.sbBody12,
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 17.w, right: 13.w, bottom: 14.h),
              child: Column(
                spacing: 10.h,
                children: [
                  IconSliderTextRow(
                    icon: asset.healthIcon.svg(width: 13.w, height: 11.h),
                    value: getPercentage('health-sport').toStringAsFixed(0),
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.homeIcon.svg(width: 13.w, height: 12.h),
                    value: getPercentage('family-home').toStringAsFixed(0),
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.moneyIcon.svg(width: 13.w, height: 13.h),
                    value: getPercentage('finance').toStringAsFixed(0),
                    sliderBorderColor: color.progressColors.highColor,
                    sliderFillColor: color.progressColors.liteIndicatorColor,
                    sliderBgColor: color.bgColors.transparent,
                    textStyle: textStyle.body.sbBody12,
                  ),
                  IconSliderTextRow(
                    icon: asset.restIcon.svg(width: 13.w, height: 14.h),
                    value: getPercentage('leisure').toStringAsFixed(0),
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
