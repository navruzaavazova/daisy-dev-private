// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_category_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubCategoryStatsResponse _$SubCategoryStatsResponseFromJson(
        Map<String, dynamic> json) =>
    SubCategoryStatsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SubCategoryStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SubCategoryStatsResponseToJson(
        SubCategoryStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
