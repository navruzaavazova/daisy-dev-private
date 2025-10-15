// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interaction_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InteractionResponseDto _$InteractionResponseDtoFromJson(
        Map<String, dynamic> json) =>
    InteractionResponseDto(
      id: (json['id'] as num).toInt(),
      user: (json['user'] as num).toInt(),
      userEmail: json['user_email'] as String,
      contactName: json['contact_name'] as String,
      interactionType: json['interaction_type'] as String,
      interactionTypeDisplay: json['interaction_type_display'] as String,
      emotionalState: json['emotional_state'] as String,
      emotionalStateDisplay: json['emotional_state_display'] as String,
      comment: json['comment'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$InteractionResponseDtoToJson(
        InteractionResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'user_email': instance.userEmail,
      'contact_name': instance.contactName,
      'interaction_type': instance.interactionType,
      'interaction_type_display': instance.interactionTypeDisplay,
      'emotional_state': instance.emotionalState,
      'emotional_state_display': instance.emotionalStateDisplay,
      'comment': instance.comment,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
