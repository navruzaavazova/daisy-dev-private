// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordResponse _$HealthRecordResponseFromJson(
        Map<String, dynamic> json) =>
    HealthRecordResponse(
      data: json['data'] == null
          ? null
          : HealthRecordDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$HealthRecordResponseToJson(
        HealthRecordResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
