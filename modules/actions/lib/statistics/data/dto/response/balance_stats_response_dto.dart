import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_stats_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)

class BalanceStatsResponseDto {
  const BalanceStatsResponseDto({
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
  factory BalanceStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceStatsResponseDtoFromJson(json);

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
  final List<BalanceSubStatsDto> subcategories;
  final String period;
  final String startDate;
  final String endDate;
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