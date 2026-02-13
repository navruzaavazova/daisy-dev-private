// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportReportDto _$ExportReportDtoFromJson(Map<String, dynamic> json) =>
    ExportReportDto(
      results: json['results'] == null
          ? null
          : ReportResponseDto.fromJson(json['results'] as Map<String, dynamic>),
      id: (json['id'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      userEmail: json['user_email'] as String,
      period: json['period'] as String,
      periodDisplay: json['period_display'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$ExportReportDtoToJson(ExportReportDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'user_email': instance.userEmail,
      'period': instance.period,
      'period_display': instance.periodDisplay,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'results': instance.results,
    };
