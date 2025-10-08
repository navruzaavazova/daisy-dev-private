// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InsightsResponseDto _$InsightsResponseDtoFromJson(Map<String, dynamic> json) =>
    InsightsResponseDto(
      highlight: json['highlight'] as String?,
      recommendation: json['recommendation'] as String?,
    );

Map<String, dynamic> _$InsightsResponseDtoToJson(
        InsightsResponseDto instance) =>
    <String, dynamic>{
      'highlight': instance.highlight,
      'recommendation': instance.recommendation,
    };
