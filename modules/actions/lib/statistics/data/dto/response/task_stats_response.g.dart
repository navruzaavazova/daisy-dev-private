// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskStatsResponse _$TaskStatsResponseFromJson(Map<String, dynamic> json) =>
    TaskStatsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TaskStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$TaskStatsResponseToJson(TaskStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
