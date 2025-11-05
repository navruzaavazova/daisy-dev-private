// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_sub_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceSubStatsDto _$BalanceSubStatsDtoFromJson(Map<String, dynamic> json) =>
    BalanceSubStatsDto(
      subcategoryId: (json['subcategory_id'] as num).toInt(),
      subcategoryName: json['subcategory_name'] as String,
      subcategorySlug: json['subcategory_slug'] as String,
      actualDuration: json['actual_duration'] as String,
      durationHours: (json['duration_hours'] as num).toDouble(),
    );

Map<String, dynamic> _$BalanceSubStatsDtoToJson(BalanceSubStatsDto instance) =>
    <String, dynamic>{
      'subcategory_id': instance.subcategoryId,
      'subcategory_name': instance.subcategoryName,
      'subcategory_slug': instance.subcategorySlug,
      'actual_duration': instance.actualDuration,
      'duration_hours': instance.durationHours,
    };
