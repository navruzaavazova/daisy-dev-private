// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PushNotificationResponse _$PushNotificationResponseFromJson(
        Map<String, dynamic> json) =>
    PushNotificationResponse(
      data: json['data'] == null
          ? null
          : PushNotificationDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$PushNotificationResponseToJson(
        PushNotificationResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
