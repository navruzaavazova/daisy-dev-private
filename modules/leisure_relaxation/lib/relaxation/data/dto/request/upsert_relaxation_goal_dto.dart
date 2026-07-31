import 'package:freezed_annotation/freezed_annotation.dart';

part 'upsert_relaxation_goal_dto.g.dart';

/// Тело `POST /relaxation/goals/` и `PATCH /relaxation/goals/{id}/`.
///
/// При PATCH обычно летит только `target_minutes` — `includeIfNull: false`
/// отсекает остальное.
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class UpsertRelaxationGoalDto {
  const UpsertRelaxationGoalDto({
    required this.targetMinutes,
    this.kind,
    this.period,
  });

  final int targetMinutes;
  final String? kind;
  final String? period;

  Map<String, dynamic> toJson() => _$UpsertRelaxationGoalDtoToJson(this);
}
