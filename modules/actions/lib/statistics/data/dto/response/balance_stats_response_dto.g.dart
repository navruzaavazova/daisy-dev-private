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
      plannedHours: (json['planned_hours'] as num).toDouble(),
      actualHours: (json['actual_hours'] as num).toDouble(),
      difference: (json['difference'] as num).toDouble(),
      percentage: (json['percentage'] as num).toDouble(),
      balanceStatus: json['balance_status'] as String,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
    );

Map<String, dynamic> _$BalanceStatsResponseDtoToJson(
        BalanceStatsResponseDto instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'planned_hours': instance.plannedHours,
      'actual_hours': instance.actualHours,
      'difference': instance.difference,
      'percentage': instance.percentage,
      'balance_status': instance.balanceStatus,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };
