// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TasksListDto _$TasksListDtoFromJson(Map<String, dynamic> json) => TasksListDto(
      count: (json['count'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
    );

Map<String, dynamic> _$TasksListDtoToJson(TasksListDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
