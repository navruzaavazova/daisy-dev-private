import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'health_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthReportDto {
  const HealthReportDto({
    this.overallHealthPercentage,
    this.healthHistory,
    this.steps,
    this.caloriesToday,
  });

  factory HealthReportDto.fromJson(Map<String, dynamic> json) =>
      _$HealthReportDtoFromJson(json);

  final num? overallHealthPercentage;
  final List<HealthHistoryPointDto>? healthHistory;

  /// Шаги за сегодня. `num`, а не `int`: бэкенд может прислать и `8432.0`.
  final num? steps;
  final num? caloriesToday;
}

// "health": {
//   "overall_health_percentage": null,
//   "health_history": [ { ... } ],
//   "steps": 8432,
//   "calories_today": 1450.0
// }
