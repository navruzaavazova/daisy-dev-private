import 'package:common_base/common_base.dart';
import 'package:reports/reports.dart';

extension ReportMapper on ReportDto {
  ReportModel toEntity() {
    return ReportModel(
      categoryId: categoryId ?? 0,
      categoryName: categoryName ?? '',
      categorySlug: categorySlug ?? '',
      actualHours: actualHours ?? 0,
      difference: difference ?? 0,
      percentage: percentage ?? 0,
      balanceStatus: balanceStatus ?? '',
      period: period?.toConvertPeriod ?? PeriodEnum.unknown,
      startDate: startDate ?? '',
      endDate: endDate ?? '',
      plannedHours: plannedHours ?? 0,
      subcategories: subcategories
              ?.map(
                (e) => ReportSubcategoryModel(
                  subcategoryId: e.subcategoryId ?? 0,
                  subcategoryName: e.subcategoryName ?? '',
                  subcategorySlug: e.subcategorySlug ?? '',
                  actualHours: e.actualHours ?? 0,
                  distributionPercentage: e.distributionPercentage ?? 0,
                ),
              )
              .toList() ??
          [],
      aiInsights: aiInsights
              ?.map(
                (e) => ReportAiInsightModel(
                  highlight: e.highlight ?? '',
                  recommendation: e.recommendation ?? '',
                ),
              )
              .toList() ??
          [],
    );
  }
}
