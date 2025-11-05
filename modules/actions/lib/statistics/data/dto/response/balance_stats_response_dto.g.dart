// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceStatsResponseDto _$BalanceStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    BalanceStatsResponseDto(
      categoryId: (json['category_id'] as num).toInt(),
      categoryName: json['category_name'] as String,
      categorySlug: json['category_slug'] as String,
      plannedHours: (json['planned_hours'] as num).toDouble(),
      actualHours: (json['actual_hours'] as num).toDouble(),
      plannedDuration: json['planned_duration'] as String,
      actualDuration: json['actual_duration'] as String,
      difference: (json['difference'] as num).toDouble(),
      percentage: (json['percentage'] as num).toDouble(),
      balanceStatus: json['balance_status'] as String,
      subcategories: (json['subcategories'] as List<dynamic>)
          .map((e) => BalanceSubStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      period: json['period'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
    );

Map<String, dynamic> _$BalanceStatsResponseDtoToJson(
        BalanceStatsResponseDto instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'category_slug': instance.categorySlug,
      'planned_hours': instance.plannedHours,
      'actual_hours': instance.actualHours,
      'planned_duration': instance.plannedDuration,
      'actual_duration': instance.actualDuration,
      'difference': instance.difference,
      'percentage': instance.percentage,
      'balance_status': instance.balanceStatus,
      'subcategories': instance.subcategories,
      'period': instance.period,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
    };
