// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyStatsResponse _$DailyStatsResponseFromJson(Map<String, dynamic> json) =>
    DailyStatsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DailyStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DailyStatsResponseToJson(DailyStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
