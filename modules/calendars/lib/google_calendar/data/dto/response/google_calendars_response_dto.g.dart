// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_calendars_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleCalendarsResponseDto _$GoogleCalendarsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    GoogleCalendarsResponseDto(
      calendars: (json['calendars'] as List<dynamic>)
          .map((e) => GoogleCalendarsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GoogleCalendarsResponseDtoToJson(
        GoogleCalendarsResponseDto instance) =>
    <String, dynamic>{
      'calendars': instance.calendars,
    };
