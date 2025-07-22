// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpResponseDto _$VerifyOtpResponseDtoFromJson(
        Map<String, dynamic> json) =>
    VerifyOtpResponseDto(
      detail: json['detail'] as String,
      otpValid: json['otp_valid'] as bool,
    );

Map<String, dynamic> _$VerifyOtpResponseDtoToJson(
        VerifyOtpResponseDto instance) =>
    <String, dynamic>{
      'detail': instance.detail,
      'otp_valid': instance.otpValid,
    };
