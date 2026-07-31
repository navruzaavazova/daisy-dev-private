// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_sessions_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationSessionsListDto _$RelaxationSessionsListDtoFromJson(Map<String, dynamic> json) => RelaxationSessionsListDto(
      count: (json['count'] as num).toInt(),
      results: (json['results'] as List<dynamic>)
          .map((e) => RelaxationSessionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
    );

Map<String, dynamic> _$RelaxationSessionsListDtoToJson(RelaxationSessionsListDto instance) => <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
