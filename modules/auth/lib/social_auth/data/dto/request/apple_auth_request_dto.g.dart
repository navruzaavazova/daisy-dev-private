// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apple_auth_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppleAuthRequestDto _$AppleAuthRequestDtoFromJson(Map<String, dynamic> json) =>
    AppleAuthRequestDto(
      idToken: json['id_token'] as String,
      firstName: json['first_name'] as String,
    );

Map<String, dynamic> _$AppleAuthRequestDtoToJson(
        AppleAuthRequestDto instance) =>
    <String, dynamic>{
      'id_token': instance.idToken,
      'first_name': instance.firstName,
    };
