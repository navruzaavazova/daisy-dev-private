// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_interaction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecentInteractionDto _$RecentInteractionDtoFromJson(
        Map<String, dynamic> json) =>
    RecentInteractionDto(
      id: (json['id'] as num?)?.toInt(),
      interactionType: json['interaction_type'] as String?,
      interactionTypeDisplay: json['interaction_type_display'] as String?,
      title: json['title'] as String?,
      occurredAt: json['occurred_at'] as String?,
      personId: (json['person_id'] as num?)?.toInt(),
      personDisplayName: json['person_display_name'] as String?,
    );

Map<String, dynamic> _$RecentInteractionDtoToJson(
        RecentInteractionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'interaction_type': instance.interactionType,
      'interaction_type_display': instance.interactionTypeDisplay,
      'title': instance.title,
      'occurred_at': instance.occurredAt,
      'person_id': instance.personId,
      'person_display_name': instance.personDisplayName,
    };
