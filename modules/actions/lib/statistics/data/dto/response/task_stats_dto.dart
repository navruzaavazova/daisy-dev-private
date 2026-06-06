import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_stats_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class TaskStatsDto {
  const TaskStatsDto({
    required this.date,
    required this.dateCompact,
    required this.weekday,
    required this.weekdayCompact,
    required this.completed,
    required this.notCompleted,
    required this.total,
    required this.completionPercentage,
    required this.completionPercentageCompact,
  });
  factory TaskStatsDto.fromJson(Map<String, dynamic> json) =>
      _$TaskStatsDtoFromJson(json);

  final String date;
  final int dateCompact;
  final String weekday;
  final String weekdayCompact;
  final int completed;
  final int notCompleted;
  final int total;
  final double completionPercentage;
  final int completionPercentageCompact;
}

// Example JSON response (GET /api/v1/stats/tasks/):
// [
//   {
//     "date": "2025-08-18",
//     "date_compact": 18,
//     "weekday": "Monday",
//     "weekday_compact": "M",
//     "completed": 5,
//     "not_completed": 2,
//     "total": 7,
//     "completion_percentage": 71.43,
//     "completion_percentage_compact": 71
//   }
// ]
