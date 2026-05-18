// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_reset_otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyResetOtpResponse _$VerifyResetOtpResponseFromJson(
        Map<String, dynamic> json) =>
    VerifyResetOtpResponse(
      data: json['data'] == null
          ? null
          : VerifyResetOtpDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VerifyResetOtpResponseToJson(
        VerifyResetOtpResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
