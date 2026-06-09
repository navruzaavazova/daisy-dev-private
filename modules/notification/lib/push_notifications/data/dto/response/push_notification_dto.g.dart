// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_notification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PushNotificationDto _$PushNotificationDtoFromJson(Map<String, dynamic> json) =>
    PushNotificationDto(
      id: (json['id'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      token: json['token'] as String,
      platform: json['platform'] as String,
    );

Map<String, dynamic> _$PushNotificationDtoToJson(
        PushNotificationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'token': instance.token,
      'platform': instance.platform,
    };
