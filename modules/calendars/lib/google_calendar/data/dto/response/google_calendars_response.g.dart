// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_calendars_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleCalendarsResponse _$GoogleCalendarsResponseFromJson(
        Map<String, dynamic> json) =>
    GoogleCalendarsResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GoogleCalendarsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GoogleCalendarsResponseToJson(
        GoogleCalendarsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
