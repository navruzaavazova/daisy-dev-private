import 'package:freezed_annotation/freezed_annotation.dart';

part 'patch_task_request_dto.g.dart';

/// Partial update body for `PATCH /api/v1/tasks/{id}`. Every field is optional
/// and `includeIfNull: false`, so only the fields the caller actually set are
/// serialized — a true PATCH, not a full replace.
@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class PatchTaskRequestDto {
  const PatchTaskRequestDto({
    this.title,
    this.startTime,
    this.endTime,
    this.status,
    this.isVoiceAdded,
  });

  final String? title;

  /// ISO-8601 string ending in `Z` — the backend expects UTC.
  final String? startTime;
  final String? endTime;
  final String? status;
  final bool? isVoiceAdded;

  Map<String, dynamic> toJson() => _$PatchTaskRequestDtoToJson(this);
}
