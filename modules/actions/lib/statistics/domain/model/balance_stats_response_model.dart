class BalanceStatsResponseModel {
  const BalanceStatsResponseModel({
    required this.categoryId,
    required this.categoryName,
    required this.plannedHours,
    required this.actualHours,
    required this.difference,
    required this.percentage,
    required this.balanceStatus,
    required this.startTime,
    required this.endTime,
  });

  final int categoryId;
  final String categoryName;
  final double plannedHours;
  final double actualHours;
  final double difference;
  final double percentage;
  final String balanceStatus;
  final String startTime;
  final String endTime;
}
