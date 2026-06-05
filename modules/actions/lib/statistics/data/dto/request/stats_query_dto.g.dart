// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatsQueryDto _$StatsQueryDtoFromJson(Map<String, dynamic> json) =>
    StatsQueryDto(
      startTime: json['start_time'] == null
          ? null
          : DateTime.parse(json['start_time'] as String),
      endTime: json['end_time'] == null
          ? null
          : DateTime.parse(json['end_time'] as String),
      categoryId: (json['category_id'] as num?)?.toInt(),
      subCategoryId: (json['sub_category_id'] as num?)?.toInt(),
      compact: json['compact'] as bool?,
      source: json['source'] as String?,
    );

Map<String, dynamic> _$StatsQueryDtoToJson(StatsQueryDto instance) =>
    <String, dynamic>{
      if (instance.startTime?.toIso8601String() case final value?)
        'start_time': value,
      if (instance.endTime?.toIso8601String() case final value?)
        'end_time': value,
      if (instance.categoryId case final value?) 'category_id': value,
      if (instance.subCategoryId case final value?) 'sub_category_id': value,
      if (instance.compact case final value?) 'compact': value,
      if (instance.source case final value?) 'source': value,
    };
