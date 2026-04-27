// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_health_record_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityHealthRecordResponse _$ActivityHealthRecordResponseFromJson(
        Map<String, dynamic> json) =>
    ActivityHealthRecordResponse(
      data: json['data'] == null
          ? null
          : ActivityHealthRecordDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ActivityHealthRecordResponseToJson(
        ActivityHealthRecordResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
