import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_goal_dto.g.dart';

/// Цель отдыха как её отдаёт `/relaxation/goals/`.
///
/// `kind` и `period` держим строками — неизвестное значение разбирает маппер,
/// а не парсер.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationGoalDto {
  const RelaxationGoalDto({
    required this.id,
    required this.kind,
    required this.period,
    this.user,
    this.kindDisplay,
    this.periodDisplay,
    this.targetMinutes,
    this.targetSeconds,
    this.targetHours,
    this.createdAt,
    this.updatedAt,
  });

  factory RelaxationGoalDto.fromJson(Map<String, dynamic> json) => _$RelaxationGoalDtoFromJson(json);

  final int id;
  final int? user;
  final String kind;
  final String? kindDisplay;
  final String period;
  final String? periodDisplay;
  final int? targetMinutes;
  final int? targetSeconds;
  final double? targetHours;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
