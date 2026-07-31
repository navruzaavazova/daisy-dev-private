// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_usage_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiUsageResponse _$AiUsageResponseFromJson(Map<String, dynamic> json) =>
    AiUsageResponse(
      data: json['data'] == null
          ? null
          : AiUsageDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AiUsageResponseToJson(AiUsageResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
