import 'package:actions/actions.dart';

extension BalanceStatsMapper on BalanceStatsResponseDto {
  BalanceStatsResponseModel toEntity() {
    return BalanceStatsResponseModel(
      categoryId: categoryId,
      categoryName: categoryName,
      plannedHours: plannedHours,
      actualHours: actualHours,
      difference: difference,
      percentage: percentage,
      balanceStatus: balanceStatus,
      startTime: startTime,
      endTime: endTime,
    );
  }
}
