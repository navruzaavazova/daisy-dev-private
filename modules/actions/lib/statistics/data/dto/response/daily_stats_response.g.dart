// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyStatsResponse _$DailyStatsResponseFromJson(Map<String, dynamic> json) =>
    DailyStatsResponse(
      data: json['data'] == null
          ? null
          : DailyStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DailyStatsResponseToJson(DailyStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
