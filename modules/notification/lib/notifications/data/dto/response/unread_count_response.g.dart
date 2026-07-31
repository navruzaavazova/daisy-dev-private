// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unread_count_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnreadCountResponse _$UnreadCountResponseFromJson(Map<String, dynamic> json) =>
    UnreadCountResponse(
      data: json['data'] == null
          ? null
          : UnreadCountDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$UnreadCountResponseToJson(
        UnreadCountResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
