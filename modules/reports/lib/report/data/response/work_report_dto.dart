import 'package:freezed_annotation/freezed_annotation.dart';

part 'work_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class WorkReportDto {
  const WorkReportDto({
    this.completionPercentage,
    this.plannedCount,
    this.completedCount,
  });

  factory WorkReportDto.fromJson(Map<String, dynamic> json) =>
      _$WorkReportDtoFromJson(json);

  final num? completionPercentage;
  final int? plannedCount;
  final int? completedCount;
}

// "work": {
//   "completion_percentage": 66.67,
//   "planned_count": 3,
//   "completed_count": 2
// }
