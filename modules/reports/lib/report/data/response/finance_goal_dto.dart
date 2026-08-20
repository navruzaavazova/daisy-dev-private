import 'package:freezed_annotation/freezed_annotation.dart';

part 'finance_goal_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FinanceGoalDto {
  const FinanceGoalDto({
    this.id,
    this.title,
    this.goalType,
    this.targetAmount,
    this.currentAmount,
    this.progressPercentage,
    this.isActive,
    this.targetDate,
  });

  factory FinanceGoalDto.fromJson(Map<String, dynamic> json) =>
      _$FinanceGoalDtoFromJson(json);

  final int? id;
  final String? title;
  final String? goalType;
  final num? targetAmount;
  final num? currentAmount;
  final num? progressPercentage;
  final bool? isActive;
  final String? targetDate;
}

// {
//   "id": 11,
//   "title": "I want to buy new house.",
//   "goal_type": "saving",
//   "target_amount": 12000.0,
//   "current_amount": 2300.0,
//   "progress_percentage": 19.17,
//   "is_active": true,
//   "target_date": "2026-08-04"
// }
