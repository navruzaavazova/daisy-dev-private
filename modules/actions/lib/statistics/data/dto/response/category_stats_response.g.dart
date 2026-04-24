// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryStatsResponse _$CategoryStatsResponseFromJson(
        Map<String, dynamic> json) =>
    CategoryStatsResponse(
      data: json['data'] == null
          ? null
          : CategoryStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CategoryStatsResponseToJson(
        CategoryStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
