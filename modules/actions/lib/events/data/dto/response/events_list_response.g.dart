// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventsListResponse _$EventsListResponseFromJson(Map<String, dynamic> json) =>
    EventsListResponse(
      data: json['data'] == null
          ? null
          : EventsListDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$EventsListResponseToJson(EventsListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
