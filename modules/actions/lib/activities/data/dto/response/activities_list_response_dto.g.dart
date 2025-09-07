// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activities_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivitiesListResponseDto _$ActivitiesListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ActivitiesListResponseDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => ActivityResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActivitiesListResponseDtoToJson(
        ActivitiesListResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
