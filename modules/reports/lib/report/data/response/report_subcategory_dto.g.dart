// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_subcategory_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportSubcategoryDto _$ReportSubcategoryDtoFromJson(
        Map<String, dynamic> json) =>
    ReportSubcategoryDto(
      subcategoryId: (json['subcategory_id'] as num?)?.toInt(),
      subcategoryName: json['subcategory_name'] as String?,
      subcategorySlug: json['subcategory_slug'] as String?,
      actualHours: json['actual_hours'] as num?,
      distributionPercentage: json['distribution_percentage'] as num?,
    );

Map<String, dynamic> _$ReportSubcategoryDtoToJson(
        ReportSubcategoryDto instance) =>
    <String, dynamic>{
      'subcategory_id': instance.subcategoryId,
      'subcategory_name': instance.subcategoryName,
      'subcategory_slug': instance.subcategorySlug,
      'actual_hours': instance.actualHours,
      'distribution_percentage': instance.distributionPercentage,
    };
