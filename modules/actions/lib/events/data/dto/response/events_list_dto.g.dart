// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventsListDto _$EventsListDtoFromJson(Map<String, dynamic> json) =>
    EventsListDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => EventDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EventsListDtoToJson(EventsListDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
