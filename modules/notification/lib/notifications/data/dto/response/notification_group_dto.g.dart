// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_group_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationGroupDto _$NotificationGroupDtoFromJson(
        Map<String, dynamic> json) =>
    NotificationGroupDto(
      key: json['key'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => NotificationItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      date: json['date'] as String?,
    );

Map<String, dynamic> _$NotificationGroupDtoToJson(
        NotificationGroupDto instance) =>
    <String, dynamic>{
      'key': instance.key,
      'date': instance.date,
      'items': instance.items,
    };
