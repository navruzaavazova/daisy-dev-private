// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoalsListResponse _$GoalsListResponseFromJson(Map<String, dynamic> json) =>
    GoalsListResponse(
      data: json['data'] == null
          ? null
          : GoalsListDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GoalsListResponseToJson(GoalsListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
