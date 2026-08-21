import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'relaxation_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationReportDto {
  const RelaxationReportDto({
    this.relaxationPercentage,
    this.productiveTimeMinutes,
    this.leisureTimeMinutes,
    this.savedHours,
    this.savedHoursChangePercentage,
    this.activeHours,
    this.dailyActivitiesMinutes,
    this.hobbiesMinutes,
    this.trend,
  });

  factory RelaxationReportDto.fromJson(Map<String, dynamic> json) =>
      _$RelaxationReportDtoFromJson(json);

  final num? relaxationPercentage;
  final num? productiveTimeMinutes;
  final num? leisureTimeMinutes;
  final num? savedHours;
  final num? savedHoursChangePercentage;
  final num? activeHours;
  final num? dailyActivitiesMinutes;
  final num? hobbiesMinutes;
  final List<RelaxationTrendPointDto>? trend;
}

// "relaxation": {
//   "relaxation_percentage": 158.33,
//   "productive_time_minutes": 30.0,
//   "leisure_time_minutes": 94.0,
//   "saved_hours": 2.5,
//   "saved_hours_change_percentage": 15.0,
//   "active_hours": 0.5,
//   "daily_activities_minutes": 45.0,
//   "hobbies_minutes": 54.0,
//   "trend": [ { ... } ]
// }
