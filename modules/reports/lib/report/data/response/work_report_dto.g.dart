// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkReportDto _$WorkReportDtoFromJson(Map<String, dynamic> json) =>
    WorkReportDto(
      completionPercentage: json['completion_percentage'] as num?,
      plannedCount: (json['planned_count'] as num?)?.toInt(),
      completedCount: (json['completed_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WorkReportDtoToJson(WorkReportDto instance) =>
    <String, dynamic>{
      'completion_percentage': instance.completionPercentage,
      'planned_count': instance.plannedCount,
      'completed_count': instance.completedCount,
    };
