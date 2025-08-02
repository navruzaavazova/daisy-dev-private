// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_out_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogOutRequestDto _$LogOutRequestDtoFromJson(Map<String, dynamic> json) =>
    LogOutRequestDto(
      refreshToken: json['refresh_token'] as String,
    );

Map<String, dynamic> _$LogOutRequestDtoToJson(LogOutRequestDto instance) =>
    <String, dynamic>{
      'refresh_token': instance.refreshToken,
    };
