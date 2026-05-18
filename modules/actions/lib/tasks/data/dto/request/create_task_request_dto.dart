import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_task_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class CreateTaskRequestDto {
  const CreateTaskRequestDto({
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.isVoiceAdded,
  });

  /// ISO-8601 string ending in `Z` — the backend expects UTC.
  final String title;
  final String startTime;
  final String endTime;
  final String status;
  final bool isVoiceAdded;

  Map<String, dynamic> toJson() => _$CreateTaskRequestDtoToJson(this);
}
