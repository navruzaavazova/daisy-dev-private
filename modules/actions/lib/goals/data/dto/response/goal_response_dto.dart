import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_response_dto.g.dart';
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoalResponseDto {
  const GoalResponseDto({
    required this.id,
    required this.user,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.category,
    required this.categoryDisplay,
    required this.taskCount,
    required this.status,
    required this.statusDisplay,
    required this.isVoiceAdded,
    required this.createdAt,
    required this.updatedAt,
  });
  factory GoalResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GoalResponseDtoFromJson(json);

  final int id;
  final int user;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int category;
  final String categoryDisplay;
  final String status;
  final String statusDisplay;
  final bool isVoiceAdded;
  final int taskCount;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Example JSON response
// {
//   "id": 3,
//   "user": 1,
//   "title": "Build Personal Portfolio Website",
//   "description": "Create a professional portfolio website showcasing my projects and skills",
//   "category": 2,
//   "category_display": "Professional Development",
//   "start_time": "2024-08-15T00:00:00Z",
//   "end_time": "2024-10-15T23:59:59Z",
//   "status": "not_started",
//   "status_display": "Not Started",
//   "is_voice_added": false,
//   "task_count": 0,
//   "created_at": "2024-08-07T16:00:00Z",
//   "updated_at": "2024-08-07T16:00:00Z"
// }