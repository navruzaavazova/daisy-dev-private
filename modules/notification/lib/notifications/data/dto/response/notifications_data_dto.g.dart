// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsDataDto _$NotificationsDataDtoFromJson(
        Map<String, dynamic> json) =>
    NotificationsDataDto(
      unreadCount: (json['unread_count'] as num).toInt(),
      groups: (json['groups'] as List<dynamic>)
          .map((e) => NotificationGroupDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['next_cursor'] as String?,
      hasMore: json['has_more'] as bool? ?? false,
    );

Map<String, dynamic> _$NotificationsDataDtoToJson(
        NotificationsDataDto instance) =>
    <String, dynamic>{
      'unread_count': instance.unreadCount,
      'groups': instance.groups,
      'next_cursor': instance.nextCursor,
      'has_more': instance.hasMore,
    };
