import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ActivityRequestDto {
  const ActivityRequestDto({
    required this.customActivityId,
    required this.subCategory,
    required this.status,
    this.source,
    this.event,
    this.title,
    this.startTime,
    this.endTime,
  });
  final String customActivityId;
  final int? event;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final int subCategory;
  final String status;
  final String? source;
  final bool isVoiceAdded = false;

  Map<String, dynamic> toJson() => _$ActivityRequestDtoToJson(this);
}

// Example JSON request
// {
//   "event": 0,
//   "title": "string",
//   "start_time": "2025-09-05T11:34:42.416Z",
//   "end_time": "2025-09-05T11:34:42.416Z",
//   "sub_category": 0,
//   "status": "completed",
//   "is_voice_added": true
// }
