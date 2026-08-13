// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationReportDto _$RelaxationReportDtoFromJson(Map<String, dynamic> json) =>
    RelaxationReportDto(
      relaxationPercentage: json['relaxation_percentage'] as num?,
      productiveTimeMinutes: json['productive_time_minutes'] as num?,
      leisureTimeMinutes: json['leisure_time_minutes'] as num?,
      savedHours: json['saved_hours'] as num?,
      savedHoursChangePercentage: json['saved_hours_change_percentage'] as num?,
      activeHours: json['active_hours'] as num?,
      dailyActivitiesMinutes: json['daily_activities_minutes'] as num?,
      hobbiesMinutes: json['hobbies_minutes'] as num?,
      trend: (json['trend'] as List<dynamic>?)
          ?.map((e) =>
              RelaxationTrendPointDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RelaxationReportDtoToJson(
        RelaxationReportDto instance) =>
    <String, dynamic>{
      'relaxation_percentage': instance.relaxationPercentage,
      'productive_time_minutes': instance.productiveTimeMinutes,
      'leisure_time_minutes': instance.leisureTimeMinutes,
      'saved_hours': instance.savedHours,
      'saved_hours_change_percentage': instance.savedHoursChangePercentage,
      'active_hours': instance.activeHours,
      'daily_activities_minutes': instance.dailyActivitiesMinutes,
      'hobbies_minutes': instance.hobbiesMinutes,
      'trend': instance.trend,
    };
