import 'package:actions/actions.dart';

extension BalanceStatsMapper on BalanceStatsResponseDto {
  BalanceStatsResponseModel toEntity() {
    return BalanceStatsResponseModel(
      categoryId: categoryId,
      categoryName: categoryName,
      categorySlug: categorySlug,
      plannedHours: plannedHours,
      actualHours: actualHours,
      plannedDuration: plannedDuration,
      actualDuration: actualDuration,
      difference: difference,
      percentage: percentage,
      balanceStatus: balanceStatus,
      subcategories: subcategories.map((e) => e.toEntity()).toList(),
      period: period,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
