import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)

class BalanceStatsResponseDto {
  const BalanceStatsResponseDto({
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
  factory BalanceStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceStatsResponseDtoFromJson(json);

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




/// Example json response
///   {
  //   "category_id": 1,
  //   "category_name": "Work & Study",
  //   "planned_hours": 0,
  //   "actual_hours": 0,
  //   "difference": 0,
  //   "percentage": 0,
  //   "balance_status": "balanced",
  //   "start_time": "2025-09-22",
  //   "end_time": "2025-09-28"
  // }