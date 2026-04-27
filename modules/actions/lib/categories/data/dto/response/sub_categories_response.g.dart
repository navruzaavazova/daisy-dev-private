// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_categories_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubCategoriesResponse _$SubCategoriesResponseFromJson(
        Map<String, dynamic> json) =>
    SubCategoriesResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SubCategoriesDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SubCategoriesResponseToJson(
        SubCategoriesResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
