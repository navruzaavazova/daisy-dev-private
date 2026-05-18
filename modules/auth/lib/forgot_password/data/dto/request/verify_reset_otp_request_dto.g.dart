// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_reset_otp_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyResetOtpRequestDto _$VerifyResetOtpRequestDtoFromJson(
        Map<String, dynamic> json) =>
    VerifyResetOtpRequestDto(
      email: json['email'] as String,
      otpCode: json['otp_code'] as String,
    );

Map<String, dynamic> _$VerifyResetOtpRequestDtoToJson(
        VerifyResetOtpRequestDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'otp_code': instance.otpCode,
    };
