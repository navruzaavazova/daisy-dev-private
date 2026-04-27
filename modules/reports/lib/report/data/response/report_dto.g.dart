// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportDto _$ReportDtoFromJson(Map<String, dynamic> json) => ReportDto(
      categoryId: (json['category_id'] as num?)?.toInt(),
      categoryName: json['category_name'] as String?,
      categorySlug: json['category_slug'] as String?,
      plannedHours: json['planned_hours'] as num?,
      actualHours: json['actual_hours'] as num?,
      difference: json['difference'] as num?,
      percentage: json['percentage'] as num?,
      balanceStatus: json['balance_status'] as String?,
      period: json['period'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      subcategories: (json['subcategories'] as List<dynamic>?)
          ?.map((e) => ReportSubcategoryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      aiInsights: (json['ai_insights'] as List<dynamic>?)
          ?.map((e) => ReportAiInsightDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReportDtoToJson(ReportDto instance) => <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'category_slug': instance.categorySlug,
      'planned_hours': instance.plannedHours,
      'actual_hours': instance.actualHours,
      'difference': instance.difference,
      'percentage': instance.percentage,
      'balance_status': instance.balanceStatus,
      'period': instance.period,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'subcategories': instance.subcategories,
      'ai_insights': instance.aiInsights,
    };
