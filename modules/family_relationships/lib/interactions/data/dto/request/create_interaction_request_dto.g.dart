// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_interaction_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateInteractionRequestDto _$CreateInteractionRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreateInteractionRequestDto(
      contactName: json['contact_name'] as String,
      interactionType: json['interaction_type'] as String,
      emotionalState: json['emotional_state'] as String,
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$CreateInteractionRequestDtoToJson(
        CreateInteractionRequestDto instance) =>
    <String, dynamic>{
      'contact_name': instance.contactName,
      'interaction_type': instance.interactionType,
      'emotional_state': instance.emotionalState,
      'comment': instance.comment,
    };
