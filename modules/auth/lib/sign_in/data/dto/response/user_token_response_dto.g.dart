// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_token_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserTokenResponseDto _$UserTokenResponseDtoFromJson(
        Map<String, dynamic> json) =>
    UserTokenResponseDto(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$UserTokenResponseDtoToJson(
        UserTokenResponseDto instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };
