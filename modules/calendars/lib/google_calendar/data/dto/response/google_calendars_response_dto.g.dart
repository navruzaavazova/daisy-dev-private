// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_calendars_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleCalendarsResponseDto _$GoogleCalendarsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    GoogleCalendarsResponseDto(
      kind: json['kind'] as String?,
      etag: json['etag'] as String?,
      id: json['id'] as String,
      summary: json['summary'] as String,
      timeZone: json['time_zone'] as String?,
      colorId: json['color_id'] as String?,
      backgroundColor: json['background_color'] as String?,
      foregroundColor: json['foreground_color'] as String?,
      selected: json['selected'] as bool?,
      accessRole: json['access_role'] as String?,
      primary: json['primary'] as bool?,
    );

Map<String, dynamic> _$GoogleCalendarsResponseDtoToJson(
        GoogleCalendarsResponseDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'etag': instance.etag,
      'id': instance.id,
      'summary': instance.summary,
      'time_zone': instance.timeZone,
      'color_id': instance.colorId,
      'background_color': instance.backgroundColor,
      'foreground_color': instance.foregroundColor,
      'selected': instance.selected,
      'access_role': instance.accessRole,
      'primary': instance.primary,
    };
