// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportResponseDto _$ExportResponseDtoFromJson(Map<String, dynamic> json) =>
    ExportResponseDto(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => ExportReportDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExportResponseDtoToJson(ExportResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
