// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_insights_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiInsightsResponse _$AiInsightsResponseFromJson(Map<String, dynamic> json) =>
    AiInsightsResponse(
      data: json['data'] == null
          ? null
          : AiInsightsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AiInsightsResponseToJson(AiInsightsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
