import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_history_point_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class HealthHistoryPointDto {
  const HealthHistoryPointDto({
    this.date,
    this.recoveryPct,
    this.sleepEfficiencyPct,
    this.bodyBatteryPct,
  });

  factory HealthHistoryPointDto.fromJson(Map<String, dynamic> json) =>
      _$HealthHistoryPointDtoFromJson(json);

  final String? date;
  final num? recoveryPct;
  final num? sleepEfficiencyPct;
  final num? bodyBatteryPct;
}

// {
//   "date": "2026-08-15",
//   "recovery_pct": 72.0,
//   "sleep_efficiency_pct": 88.0,
//   "body_battery_pct": null
// }
