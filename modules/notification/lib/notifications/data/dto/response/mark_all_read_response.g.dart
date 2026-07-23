// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_all_read_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkAllReadResponse _$MarkAllReadResponseFromJson(Map<String, dynamic> json) =>
    MarkAllReadResponse(
      data: json['data'] == null
          ? null
          : MarkAllReadDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$MarkAllReadResponseToJson(
        MarkAllReadResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
