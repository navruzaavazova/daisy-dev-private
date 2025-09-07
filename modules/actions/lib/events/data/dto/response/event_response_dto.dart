import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_response_dto.g.dart';
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EventResponseDto {
  const EventResponseDto({
    required this.id,
    this.customEventId,
    required this.user,
    this.task,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.durationSeconds,
    required this.durationMinutes,
    required this.durationHours,
    required this.category,
    required this.categoryDisplay,
    required this.subCategory,
    required this.subCategoryDisplay,
    required this.status,
    required this.statusDisplay,
    required this.source,
    required this.sourceDisplay,
    required this.isVoiceAdded,
    required this.isSyncedWithGoogleCalendar,
    required this.relatedPeople,
    required this.relatedPeopleDetails,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  factory EventResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EventResponseDtoFromJson(json);
      final int id;
      final String? customEventId;
      final int user;
      final int? task;
      final String title;
      final String description;
      final DateTime startTime;
      final DateTime endTime;
      final String duration;
      final int durationSeconds;
      final int durationMinutes;
      final int durationHours;
      final int category;
      final String categoryDisplay;
      final int subCategory;
      final String subCategoryDisplay;
      final String status;
      final String statusDisplay;
      final String source;
      final String sourceDisplay;
      final bool isVoiceAdded;
      final bool isSyncedWithGoogleCalendar;
      final List<int>? relatedPeople;
      final List<dynamic>? relatedPeopleDetails;
      final DateTime? completedAt;
      final DateTime createdAt;
      final DateTime updatedAt;

}

// Example JSON response
// {
//   "id": 2,
//   "custom_event_id": null,
//   "user": 1,
//   "task": null,
//   "title": "Doctor Appointment",
//   "description": "Annual check-up",
//   "start_time": "2024-08-08T10:00:00Z",
//   "end_time": "2024-08-08T11:00:00Z",
//   "duration": "01:00:00",
//   "duration_seconds": 3600,
//   "duration_minutes": 60,
//   "duration_hours": 1,
//   "category": 4,
//   "category_display": "Health",
//   "sub_category": 12,
//   "sub_category_display": "Medical",
//   "status": "scheduled",
//   "status_display": "Scheduled",
//   "source": "manual",
//   "source_display": "Manual",
//   "is_voice_added": false,
//   "is_synced_with_google_calendar": false,
//   "related_people": [],
//   "related_people_details": [],
//   "completed_at": null,
//   "created_at": "2024-08-07T16:00:00Z",
//   "updated_at": "2024-08-07T16:00:00Z"
// }