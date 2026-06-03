// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_connection_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateConnectionRequestDto _$CreateConnectionRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreateConnectionRequestDto(
      personId: (json['person_id'] as num).toInt(),
      type: json['type'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CreateConnectionRequestDtoToJson(
        CreateConnectionRequestDto instance) =>
    <String, dynamic>{
      'person_id': instance.personId,
      'type': instance.type,
      if (instance.notes case final value?) 'notes': value,
    };
