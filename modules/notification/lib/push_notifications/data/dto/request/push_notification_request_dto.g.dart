// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_notification_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PushNotificationRequestDto _$PushNotificationRequestDtoFromJson(
        Map<String, dynamic> json) =>
    PushNotificationRequestDto(
      token: json['token'] as String,
      platform: json['platform'] as String,
    );

Map<String, dynamic> _$PushNotificationRequestDtoToJson(
        PushNotificationRequestDto instance) =>
    <String, dynamic>{
      'token': instance.token,
      'platform': instance.platform,
    };
