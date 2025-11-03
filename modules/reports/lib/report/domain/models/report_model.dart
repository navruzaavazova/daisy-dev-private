import 'package:common_base/common_base.dart';
import 'package:reports/reports.dart';

class ReportModel {
  const ReportModel({
    required this.categoryId,
    required this.categoryName,
    required this.categorySlug,
    required this.plannedHours,
    required this.actualHours,
    required this.difference,
    required this.percentage,
    required this.balanceStatus,
    required this.period,
    required this.startDate,
    required this.endDate,
    required this.subcategories,
    required this.aiInsights,
  });

  final int categoryId;
  final String categoryName;
  final String categorySlug;
  final num plannedHours;
  final num actualHours;
  final num difference;
  final num percentage;
  final String balanceStatus;
  final PeriodEnum period;
  final String startDate;
  final String endDate;
  final List<ReportSubcategoryModel> subcategories;
  final List<ReportAiInsightModel> aiInsights;
}
