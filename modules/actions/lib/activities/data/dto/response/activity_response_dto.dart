import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ActivityResponseDto {
  const ActivityResponseDto({
    required this.id,
    required this.user,
    required this.source,
    required this.sourceDisplay,
    required this.durationSeconds,
    required this.durationMinutes,
    required this.durationHours,
    required this.category,
    required this.categoryDisplay,
    required this.subCategory,
    required this.subCategoryDisplay,
    required this.status,
    required this.statusDisplay,
    required this.isVoiceAdded,
    required this.createdAt,
    required this.updatedAt,
    this.customActivityId,
    this.event,
    this.title,
    this.startTime,
    this.endTime,
    this.duration,
    this.healthRecords,
  });
  factory ActivityResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ActivityResponseDtoFromJson(json);

  final int id;
  final String? customActivityId;
  final int user;
  final int? event;
  final String? source;
  final String? sourceDisplay;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? duration;
  final int durationSeconds;
  final double durationMinutes;
  final double durationHours;
  final int category;
  final String categoryDisplay;
  final int subCategory;
  final String subCategoryDisplay;
  final String status;
  final String statusDisplay;
  final bool isVoiceAdded;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ActivityHealthRecordResponseDto>? healthRecords;
}


// Example JSON response
// {
//   "id": 3,
//   "user": 1,
//   "event": 7,
//   "title": "Bug Investigation",
//   "start_time": "2024-08-08T10:00:00Z",
//   "end_time": "2024-08-08T12:00:00Z",
//   "duration": "02:00:00",
//   "duration_seconds": 7200,
//   "duration_minutes": 120,
//   "duration_hours": 2,
//   "category": 3,
//   "category_display": "Development",
//   "sub_category": 9,
//   "sub_category_display": "Debugging",
//   "status": "scheduled",
//   "status_display": "Scheduled",
//   "is_voice_added": false,
//   "created_at": "2024-08-07T15:00:00Z",
//   "updated_at": "2024-08-07T15:00:00Z"
// }