import 'package:actions/actions.dart';

class BalanceStatsResponseModel {
  const BalanceStatsResponseModel({
    required this.categoryId,
    required this.categoryName,
    required this.categorySlug,
    required this.plannedHours,
    required this.actualHours,
    required this.plannedDuration,
    required this.actualDuration,
    required this.difference,
    required this.percentage,
    required this.balanceStatus,
    required this.subcategories,
    required this.period,
    required this.startDate,
    required this.endDate,
  });

  final int categoryId;
  final String categoryName;
  final String categorySlug;
  final double plannedHours;
  final double actualHours;
  final String plannedDuration;
  final String actualDuration;
  final double difference;
  final double percentage;
  final String balanceStatus;
  final List<BalanceSubCategoryModel> subcategories;
  final String period;
  final String startDate;
  final String endDate;
}
