// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SummaryStatsResponse _$SummaryStatsResponseFromJson(
        Map<String, dynamic> json) =>
    SummaryStatsResponse(
      data: json['data'] == null
          ? null
          : SummaryStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SummaryStatsResponseToJson(
        SummaryStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
