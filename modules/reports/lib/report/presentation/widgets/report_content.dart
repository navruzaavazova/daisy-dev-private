import 'dart:io';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';
import 'package:share_plus/share_plus.dart';

/// Сам отчёт: периоды, категории, PDF-экспорт.
///
/// Рендерится только подписчикам — гейт живёт в [ReportScreen]. Данные
/// запрашиваются в initState, поэтому у Free-пользователя запроса не будет.
class ReportContent extends StatefulWidget {
  const ReportContent({super.key, required this.router});
  final ReportRouter router;

  @override
  State<ReportContent> createState() => _ReportContentState();
}

class _ReportContentState extends State<ReportContent> {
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
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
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
              SizedBox(height: 20.h),
              Center(
                child: PdfDownloadButton(
                  onPressed: () async {
                    // Show filter dialog
                    final result = await showDialog<Map<String, dynamic>>(
                      context: context,
                      builder: (context) => PdfExportFilterDialog(
                        currentCategoryId: categorySelected,
                        currentPeriod: periodSelected,
                      ),
                    );

                    if (result == null || !context.mounted) return;

                    final exportAll = result['exportAll'] as bool;
                    final selectedPeriod = result['period'] as PeriodEnum;

                    try {
                      // Fetch reports for selected period if different
                      if (selectedPeriod != periodSelected) {
                        context.read<CreateReportBloc>().add(
                              SetCreateReportEvent(period: selectedPeriod),
                            );
                        // Wait a bit for the data to load
                        await Future.delayed(const Duration(milliseconds: 500));
                      }

                      final reports =
                          context.read<CreateReportBloc>().state.reports ?? [];

                      if (reports.isEmpty) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No reports available'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        }
                        return;
                      }

                      final pdfService = PdfGeneratorServiceImpl();
                      final File pdfFile;

                      if (exportAll) {
                        // Generate PDF for all categories
                        pdfFile = await pdfService.generateMultipleReportsPdf(
                          reports,
                          selectedPeriod,
                        );
                      } else {
                        // Generate PDF for current category only
                        final selectedReport = reports.firstWhere(
                          (r) => r.categoryId == categorySelected,
                        );
                        pdfFile =
                            await pdfService.generateReportPdf(selectedReport);
                      }

                      // Share PDF using share_plus
                      if (context.mounted) {
                        await Share.shareXFiles(
                          [XFile(pdfFile.path)],
                          subject: exportAll
                              ? 'Complete Report - All Categories'
                              : 'Report: ${reports.firstWhere((r) => r.categoryId == categorySelected).categoryName}',
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error generating PDF: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
              SizedBox(height: 10.h),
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
