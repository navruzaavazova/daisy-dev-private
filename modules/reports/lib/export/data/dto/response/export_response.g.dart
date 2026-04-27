// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExportResponse _$ExportResponseFromJson(Map<String, dynamic> json) =>
    ExportResponse(
      data: json['data'] == null
          ? null
          : ExportDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ExportResponseToJson(ExportResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
