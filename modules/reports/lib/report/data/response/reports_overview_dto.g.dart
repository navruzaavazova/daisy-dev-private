// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_overview_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsOverviewDto _$ReportsOverviewDtoFromJson(Map<String, dynamic> json) =>
    ReportsOverviewDto(
      period: json['period'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      work: json['work'] == null
          ? null
          : WorkReportDto.fromJson(json['work'] as Map<String, dynamic>),
      health: json['health'] == null
          ? null
          : HealthReportDto.fromJson(json['health'] as Map<String, dynamic>),
      relaxation: json['relaxation'] == null
          ? null
          : RelaxationReportDto.fromJson(
              json['relaxation'] as Map<String, dynamic>),
      familyRelationships: json['family_relationships'] == null
          ? null
          : FamilyRelationshipsDto.fromJson(
              json['family_relationships'] as Map<String, dynamic>),
      finance: json['finance'] == null
          ? null
          : FinanceReportDto.fromJson(json['finance'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReportsOverviewDtoToJson(ReportsOverviewDto instance) =>
    <String, dynamic>{
      'period': instance.period,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'work': instance.work,
      'health': instance.health,
      'relaxation': instance.relaxation,
      'family_relationships': instance.familyRelationships,
      'finance': instance.finance,
    };
