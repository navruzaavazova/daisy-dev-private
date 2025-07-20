// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tokens_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserTokensDto _$UserTokensDtoFromJson(Map<String, dynamic> json) =>
    UserTokensDto(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

// ignore: unused_element
Map<String, dynamic> _$UserTokensDtoToJson(UserTokensDto instance) =>
    <String, dynamic>{
      'access': instance.access,
      'refresh': instance.refresh,
    };
