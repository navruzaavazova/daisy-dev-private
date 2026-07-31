import 'package:freezed_annotation/freezed_annotation.dart';

part 'relaxation_goal_progress_dto.g.dart';

/// Элемент блока `goals` внутри статистики за период.
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationGoalProgressDto {
  const RelaxationGoalProgressDto({
    required this.id,
    required this.kind,
    this.targetMinutes,
    this.targetSeconds,
    this.actualSeconds,
    this.progressPercentage,
  });

  factory RelaxationGoalProgressDto.fromJson(Map<String, dynamic> json) => _$RelaxationGoalProgressDtoFromJson(json);

  final int id;
  final String kind;
  final int? targetMinutes;
  final int? targetSeconds;
  final int? actualSeconds;
  final double? progressPercentage;
}
