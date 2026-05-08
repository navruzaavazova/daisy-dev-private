// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_payment_secrets_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPaymentSecretsResponse _$UserPaymentSecretsResponseFromJson(
        Map<String, dynamic> json) =>
    UserPaymentSecretsResponse(
      data: json['data'] == null
          ? null
          : UserPaymentSecretsDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$UserPaymentSecretsResponseToJson(
        UserPaymentSecretsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
