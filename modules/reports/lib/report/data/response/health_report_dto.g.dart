// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthReportDto _$HealthReportDtoFromJson(Map<String, dynamic> json) =>
    HealthReportDto(
      overallHealthPercentage: json['overall_health_percentage'] as num?,
      healthHistory: (json['health_history'] as List<dynamic>?)
          ?.map(
              (e) => HealthHistoryPointDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      drinkWater: json['drink_water'] as num?,
      caloriesToday: json['calories_today'] as num?,
    );

Map<String, dynamic> _$HealthReportDtoToJson(HealthReportDto instance) =>
    <String, dynamic>{
      'overall_health_percentage': instance.overallHealthPercentage,
      'health_history': instance.healthHistory,
      'drink_water': instance.drinkWater,
      'calories_today': instance.caloriesToday,
    };
