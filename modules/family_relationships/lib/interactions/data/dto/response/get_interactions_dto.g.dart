// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_interactions_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetInteractionsDto _$GetInteractionsDtoFromJson(Map<String, dynamic> json) =>
    GetInteractionsDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => InteractionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetInteractionsDtoToJson(GetInteractionsDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
