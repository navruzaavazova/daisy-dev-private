// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportResponseDto _$ReportResponseDtoFromJson(Map<String, dynamic> json) =>
    ReportResponseDto(
      reportData: (json['report_data'] as List<dynamic>?)
          ?.map((e) => ReportDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReportResponseDtoToJson(ReportResponseDto instance) =>
    <String, dynamic>{
      'report_data': instance.reportData,
    };
