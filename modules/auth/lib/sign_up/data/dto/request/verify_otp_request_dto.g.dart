// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpRequestDto _$VerifyOtpRequestDtoFromJson(Map<String, dynamic> json) =>
    VerifyOtpRequestDto(
      email: json['email'] as String,
      otpCode: json['otp_code'] as String,
    );

Map<String, dynamic> _$VerifyOtpRequestDtoToJson(
        VerifyOtpRequestDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'otp_code': instance.otpCode,
    };
