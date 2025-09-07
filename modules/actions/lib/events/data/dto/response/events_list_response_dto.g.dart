// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventsListResponseDto _$EventsListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    EventsListResponseDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => EventResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EventsListResponseDtoToJson(
        EventsListResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
