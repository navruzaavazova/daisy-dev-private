// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_history_point_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthHistoryPointDto _$HealthHistoryPointDtoFromJson(
        Map<String, dynamic> json) =>
    HealthHistoryPointDto(
      date: json['date'] as String?,
      recoveryPct: json['recovery_pct'] as num?,
      sleepEfficiencyPct: json['sleep_efficiency_pct'] as num?,
      bodyBatteryPct: json['body_battery_pct'] as num?,
    );

Map<String, dynamic> _$HealthHistoryPointDtoToJson(
        HealthHistoryPointDto instance) =>
    <String, dynamic>{
      'date': instance.date,
      'recovery_pct': instance.recoveryPct,
      'sleep_efficiency_pct': instance.sleepEfficiencyPct,
      'body_battery_pct': instance.bodyBatteryPct,
    };
