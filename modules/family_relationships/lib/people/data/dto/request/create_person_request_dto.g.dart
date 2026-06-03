// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_person_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePersonRequestDto _$CreatePersonRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreatePersonRequestDto(
      name: json['name'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$CreatePersonRequestDtoToJson(
        CreatePersonRequestDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      if (instance.email case final value?) 'email': value,
      if (instance.phone case final value?) 'phone': value,
      if (instance.avatar case final value?) 'avatar': value,
    };
