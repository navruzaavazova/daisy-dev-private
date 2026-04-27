import 'package:freezed_annotation/freezed_annotation.dart';

part 'goal_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoalRequestDto {
  const GoalRequestDto({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.category,
    required this.status,
  });

  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String category;
  final String status;
  final bool isVoiceAdded = false;

  Map<String, dynamic> toJson() => _$GoalRequestDtoToJson(this);
}

//Example json response
// {
//   "title": "string",
//   "description": "string",
//   "category": 0,
//   "start_time": "2025-09-07T06:21:40.505Z",
//   "end_time": "2025-09-07T06:21:40.505Z",
//   "status": "not_completed",
//   "is_voice_added": true
// }
