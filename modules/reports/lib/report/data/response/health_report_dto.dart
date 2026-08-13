import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'health_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthReportDto {
  const HealthReportDto({
    this.overallHealthPercentage,
    this.healthHistory,
    this.drinkWater,
    this.caloriesToday,
  });

  factory HealthReportDto.fromJson(Map<String, dynamic> json) =>
      _$HealthReportDtoFromJson(json);

  final num? overallHealthPercentage;
  final List<HealthHistoryPointDto>? healthHistory;
  final num? drinkWater;
  final num? caloriesToday;
}

// "health": {
//   "overall_health_percentage": null,
//   "health_history": [ { ... } ],
//   "drink_water": null,
//   "calories_today": 1450.0
// }
