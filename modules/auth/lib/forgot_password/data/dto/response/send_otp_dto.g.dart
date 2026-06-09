// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_otp_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendOtpDto _$SendOtpDtoFromJson(Map<String, dynamic> json) => SendOtpDto(
      email: json['email'] as String,
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$SendOtpDtoToJson(SendOtpDto instance) =>
    <String, dynamic>{
      'detail': instance.detail,
      'email': instance.email,
    };
