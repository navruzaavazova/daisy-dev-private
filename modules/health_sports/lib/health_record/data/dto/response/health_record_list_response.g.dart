// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_record_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRecordListResponse _$HealthRecordListResponseFromJson(
        Map<String, dynamic> json) =>
    HealthRecordListResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => HealthRecordDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
