// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_reset_otp_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyResetOtpDto _$VerifyResetOtpDtoFromJson(Map<String, dynamic> json) =>
    VerifyResetOtpDto(
      detail: json['detail'] as String,
      otpValid: json['otp_valid'] as bool,
    );

Map<String, dynamic> _$VerifyResetOtpDtoToJson(VerifyResetOtpDto instance) =>
    <String, dynamic>{
      'detail': instance.detail,
      'otp_valid': instance.otpValid,
    };
