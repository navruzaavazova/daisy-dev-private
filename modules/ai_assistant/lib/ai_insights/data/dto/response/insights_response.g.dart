// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InsightsResponse _$InsightsResponseFromJson(Map<String, dynamic> json) =>
    InsightsResponse(
      data: json['data'] == null
          ? null
          : InsightsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$InsightsResponseToJson(InsightsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
