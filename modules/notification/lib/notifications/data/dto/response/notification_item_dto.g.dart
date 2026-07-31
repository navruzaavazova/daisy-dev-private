// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationItemDto _$NotificationItemDtoFromJson(Map<String, dynamic> json) =>
    NotificationItemDto(
      id: json['id'] as String,
      category: json['category'] as String,
      title: json['title'] as String,
      isRead: json['is_read'] as bool,
      subtitle: json['subtitle'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      deepLink: json['deep_link'] as String?,
      entityType: json['entity_type'] as String?,
      entityId: json['entity_id'] as String?,
    );

Map<String, dynamic> _$NotificationItemDtoToJson(
        NotificationItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'created_at': instance.createdAt?.toIso8601String(),
      'is_read': instance.isRead,
      'deep_link': instance.deepLink,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
    };
