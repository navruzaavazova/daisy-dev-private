// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthStatsResponse _$HealthStatsResponseFromJson(Map<String, dynamic> json) =>
    HealthStatsResponse(
      data: json['data'] == null
          ? null
          : HealthStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$HealthStatsResponseToJson(
        HealthStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
