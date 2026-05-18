// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TasksListResponse _$TasksListResponseFromJson(Map<String, dynamic> json) =>
    TasksListResponse(
      data: json['data'] == null
          ? null
          : TasksListDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$TasksListResponseToJson(TasksListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
