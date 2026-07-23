// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_all_read_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkAllReadDto _$MarkAllReadDtoFromJson(Map<String, dynamic> json) =>
    MarkAllReadDto(
      updatedCount: (json['updated_count'] as num).toInt(),
      unreadCount: (json['unread_count'] as num).toInt(),
    );

Map<String, dynamic> _$MarkAllReadDtoToJson(MarkAllReadDto instance) =>
    <String, dynamic>{
      'updated_count': instance.updatedCount,
      'unread_count': instance.unreadCount,
    };
