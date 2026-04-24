// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_token_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserTokenDto _$UserTokenDtoFromJson(Map<String, dynamic> json) => UserTokenDto(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$UserTokenDtoToJson(UserTokenDto instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };
