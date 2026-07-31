// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_read_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkReadDto _$MarkReadDtoFromJson(Map<String, dynamic> json) => MarkReadDto(
      id: json['id'] as String,
      isRead: json['is_read'] as bool,
      unreadCount: (json['unread_count'] as num).toInt(),
      readAt: json['read_at'] == null
          ? null
          : DateTime.parse(json['read_at'] as String),
    );

Map<String, dynamic> _$MarkReadDtoToJson(MarkReadDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'is_read': instance.isRead,
      'read_at': instance.readAt?.toIso8601String(),
      'unread_count': instance.unreadCount,
    };
