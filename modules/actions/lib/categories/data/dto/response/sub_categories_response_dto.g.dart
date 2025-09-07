// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_categories_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubCategoriesResponseDto _$SubCategoriesResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SubCategoriesResponseDto(
      category: (json['category'] as num).toInt(),
      name: json['name'] as String,
    );

// ignore: unused_element
Map<String, dynamic> _$SubCategoriesResponseDtoToJson(
        SubCategoriesResponseDto instance) =>
    <String, dynamic>{
      'category': instance.category,
      'name': instance.name,
    };
