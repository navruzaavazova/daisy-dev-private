// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_auth_user_token_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialAuthUserTokenDto _$SocialAuthUserTokenDtoFromJson(
        Map<String, dynamic> json) =>
    SocialAuthUserTokenDto(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$SocialAuthUserTokenDtoToJson(
        SocialAuthUserTokenDto instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };
