// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_interactions_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetInteractionsResponseDto _$GetInteractionsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    GetInteractionsResponseDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map(
              (e) => InteractionResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetInteractionsResponseDtoToJson(
        GetInteractionsResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
