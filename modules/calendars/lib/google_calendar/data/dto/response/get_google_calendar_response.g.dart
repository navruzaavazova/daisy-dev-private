// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_google_calendar_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGoogleCalendarResponse _$GetGoogleCalendarResponseFromJson(
        Map<String, dynamic> json) =>
    GetGoogleCalendarResponse(
      data: json['data'] == null
          ? null
          : GetGoogleCalendarDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GetGoogleCalendarResponseToJson(
        GetGoogleCalendarResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
