// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_read_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkReadResponse _$MarkReadResponseFromJson(Map<String, dynamic> json) =>
    MarkReadResponse(
      data: json['data'] == null
          ? null
          : MarkReadDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$MarkReadResponseToJson(MarkReadResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
