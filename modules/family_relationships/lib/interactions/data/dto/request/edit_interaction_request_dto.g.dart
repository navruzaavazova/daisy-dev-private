// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_interaction_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditInteractionRequestDto _$EditInteractionRequestDtoFromJson(
        Map<String, dynamic> json) =>
    EditInteractionRequestDto(
      contactName: json['contact_name'] as String?,
      interactionType: json['interaction_type'] as String?,
      emotionalState: json['emotional_state'] as String?,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$EditInteractionRequestDtoToJson(
        EditInteractionRequestDto instance) =>
    <String, dynamic>{
      'contact_name': instance.contactName,
      'interaction_type': instance.interactionType,
      'emotional_state': instance.emotionalState,
      'comment': instance.comment,
    };
