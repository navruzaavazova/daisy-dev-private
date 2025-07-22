// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_otp_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendOtpResponseDto _$SendOtpResponseDtoFromJson(Map<String, dynamic> json) =>
    SendOtpResponseDto(
      detail: json['detail'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$SendOtpResponseDtoToJson(SendOtpResponseDto instance) =>
    <String, dynamic>{
      'detail': instance.detail,
      'email': instance.email,
    };
