// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_insights_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiInsightsResponseDto _$AiInsightsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    AiInsightsResponseDto(
      category: (json['category'] as num).toInt(),
      insights: (json['insights'] as List<dynamic>?)
          ?.map((e) => InsightsResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AiInsightsResponseDtoToJson(
        AiInsightsResponseDto instance) =>
    <String, dynamic>{
      'category': instance.category,
      'insights': instance.insights,
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
