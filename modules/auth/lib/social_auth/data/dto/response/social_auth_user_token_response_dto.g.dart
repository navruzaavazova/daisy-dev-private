// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_auth_user_token_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialAuthUserTokenResponseDto _$SocialAuthUserTokenResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SocialAuthUserTokenResponseDto(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$SocialAuthUserTokenResponseDtoToJson(
        SocialAuthUserTokenResponseDto instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };
