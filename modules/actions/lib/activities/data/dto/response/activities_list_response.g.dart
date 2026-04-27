// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activities_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivitiesListResponse _$ActivitiesListResponseFromJson(
        Map<String, dynamic> json) =>
    ActivitiesListResponse(
      data: json['data'] == null
          ? null
          : ActivitiesListDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ActivitiesListResponseToJson(
        ActivitiesListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
