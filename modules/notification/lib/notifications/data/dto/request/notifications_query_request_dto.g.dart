// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_query_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsQueryRequestDto _$NotificationsQueryRequestDtoFromJson(
        Map<String, dynamic> json) =>
    NotificationsQueryRequestDto(
      category: json['category'] as String?,
      cursor: json['cursor'] as String?,
      limit: (json['limit'] as num?)?.toInt(),
      tz: json['tz'] as String?,
    );

Map<String, dynamic> _$NotificationsQueryRequestDtoToJson(
        NotificationsQueryRequestDto instance) =>
    <String, dynamic>{
      if (instance.category case final value?) 'category': value,
      if (instance.cursor case final value?) 'cursor': value,
      if (instance.limit case final value?) 'limit': value,
      if (instance.tz case final value?) 'tz': value,
    };
