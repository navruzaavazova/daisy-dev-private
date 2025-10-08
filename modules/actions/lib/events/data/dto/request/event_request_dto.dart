import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EventRequestDto {
  const EventRequestDto({
    this.customEventId,
    this.task,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.source,
    required this.subCategory,
    required this.status,
    required this.isSyncedWithGoogleCalendar,
    this.isSyncedWithAppleCalendar,
    this.relatedPeople,
  });
  final String? customEventId;
  final int? task;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String status;
  final String source;
  final bool isVoiceAdded = false;
  final bool isSyncedWithGoogleCalendar;
  final bool? isSyncedWithAppleCalendar;
  final List<int>? relatedPeople;

  Map<String, dynamic> toJson() => _$EventRequestDtoToJson(this);
}



// Example json request
//{
//   "custom_event_id": "string",
//   "task": 0,
//   "title": "string",
//   "description": "string",
//   "start_time": "2025-09-07T08:07:07.944Z",
//   "end_time": "2025-09-07T08:07:07.944Z",
//   "sub_category": 0,
//   "status": "not_completed",
//   "source": "manual",
//   "is_voice_added": true,
//   "is_synced_with_google_calendar": true,
//   "related_people": [
//     0
//   ]
// }