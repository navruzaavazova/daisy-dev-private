import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.router});
  final ReportRouter router;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateReportBloc>().add(
          SetCreateReportEvent(
            period: periodSelected,
          ),
        );
  }

  int categorySelected = 1;
  PeriodEnum periodSelected = PeriodEnum.week;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: CustomAppBar(
        title: locale.historyReports,
        avatar: CustomAvatar(
          onTap: () => widget.router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl:
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
        ),
        leftIconPress: () => widget.router.back(context),
        leftIcon: asset.backMain.svg(
          width: 17.w,
          height: 16.h,
        ),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.moneyIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 10.w,
        ),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 10.h,
                ),
                child: ReportSegmentedController(
                  selectedSegment: periodSelected.name,
                  segment1: locale.week,
                  segment2: locale.month,
                  onSegmentChosen: (value) {
                    setState(() {
                      periodSelected = value.toConvertPeriod;
                      context.read<CreateReportBloc>().add(
                            SetCreateReportEvent(
                              period: value.toConvertPeriod,
                            ),
                          );
                    });
                  },
                  height: 31.h,
                ),
              ),
              CircleMenu(
                selectedIndex: categorySelected,
                onSelected: (index) => setState(() => categorySelected = index),
              ),
              BlocBuilder<CreateReportBloc, CreateReportState>(
                builder: (context, state) {
                  if (state.status.isError) {
                    return Center(
                      child: Text(
                        'Error with loading data',
                        style: textStyle.body.rBody14
                            .copyWith(color: color.textColors.textWhite),
                      ),
                    );
                  } else if (state.status.isSuccess) {
                    final reports = state.reports ?? [];
                    final selectedReport = reports.firstWhere(
                      (r) =>
                          r.categoryId ==
                          categorySelected, // fallback на первый элемент
                    );
                    return Column(
                      spacing: 10.h,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Общий процент
                        CommonContainer(
                          borderRadius: 15.r,
                          borderColor: color.containerColors.greenBorderColor
                              .withValues(alpha: 0.7),
                          bgColor: color.containerColors.bgColor,
                          child: PercentageLevel(
                            percentage: selectedReport.percentage.toDouble(),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(
                            top: 5.h,
                            left: 10.w,
                          ),
                          child: Text(
                            "${locale.subCategories} ${selectedReport.categoryName}:",
                            style: textStyle.body.sbBody14,
                          ),
                        ),

                        // Сабкатегории
                        if (selectedReport.subcategories.isNotEmpty)
                          ...selectedReport.subcategories.map(
                            (sub) => CommonContainer(
                              borderRadius: 15.r,
                              borderColor: color
                                  .containerColors.greenBorderColor
                                  .withValues(alpha: 0.7),
                              bgColor: color.containerColors.bgColor,
                              child: SubCategoryData(
                                title: sub.subcategoryName,
                                percentage:
                                    sub.distributionPercentage.toString(),
                              ),
                            ),
                          )
                        else
                          Text(
                            "No data",
                            style: textStyle.body.rBody14
                                .copyWith(color: color.textColors.textWhite),
                          ),

                        // Время
                        CommonContainer(
                          borderRadius: 15.r,
                          borderColor: color.containerColors.greenBorderColor
                              .withValues(alpha: 0.7),
                          bgColor: color.containerColors.bgColor,
                          child: TimeLevel(
                            duration:
                                "${selectedReport.actualHours.toStringAsFixed(0)}h",
                          ),
                        ),

                        // Рекомендация
                        if (selectedReport.aiInsights.isNotEmpty)
                          HistoryAnalysis(
                            isLoading: false,
                            analysisText:
                                selectedReport.aiInsights.first.recommendation,
                          )
                        else
                          HistoryAnalysis(
                            isLoading: false,
                            analysisText: 'No Recommendation',
                          ),


                      ],
                    );
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      color: color.button.bgSecondary,
                    ),
                  );
                },
              ),
              Center(
                child: GestureDetector(
                  onTap: () {},
                  child: Text(
                    locale.history,
                    style: textStyle.body.rBody14.copyWith(
                      color: color.textColors.textWhite,
                      decoration: TextDecoration.underline,
                      decorationColor: color.textColors.textWhite,
                    ),
                  ),
                ),
              ),
               SizedBox(height: 60.h),
            ],
          ),

          // 4. DEFAULT (нет данных и не loading/error)
        ),
      ),
      bottomSheet: Container(
        color: color.bgColors.bgDeepJungleGreen,
        padding: EdgeInsets.only(
          left: 10.w,
          right: 10.w,
          top: 5.h,
          bottom: 20.h,
        ),
        child: const AssistantTextField(),
      ),
    );
  }
}
