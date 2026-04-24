// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_categories_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubCategoriesDto _$SubCategoriesDtoFromJson(Map<String, dynamic> json) =>
    SubCategoriesDto(
      category: (json['category'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$SubCategoriesDtoToJson(SubCategoriesDto instance) =>
    <String, dynamic>{
      'category': instance.category,
      'name': instance.name,
    };
