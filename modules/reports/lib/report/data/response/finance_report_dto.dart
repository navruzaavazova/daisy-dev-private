import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'finance_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FinanceReportDto {
  const FinanceReportDto({
    this.totalTargetAmount,
    this.totalCurrentAmount,
    this.overallProgressPercentage,
    this.accumulatedToTargetRatio,
    this.goals,
  });

  factory FinanceReportDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceReportDtoFromJson(json);

  final num? totalTargetAmount;
  final num? totalCurrentAmount;
  final num? overallProgressPercentage;
  final num? accumulatedToTargetRatio;
  final List<FinanceGoalDto>? goals;
}

// "finance": {
//   "total_target_amount": 16000.0,
//   "total_current_amount": 3500.0,
//   "overall_progress_percentage": 24.58,
//   "accumulated_to_target_ratio": 21.88,
//   "goals": [ { ... } ]
// }
