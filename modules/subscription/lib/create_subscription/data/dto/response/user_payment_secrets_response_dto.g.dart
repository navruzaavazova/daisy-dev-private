// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_payment_secrets_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPaymentSecretsResponseDto _$UserPaymentSecretsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    UserPaymentSecretsResponseDto(
      publishableKey: json['publishableKey'] as String,
      customerId: json['customerId'] as String,
      customerEphemeralKeySecret: json['customerEphemeralKeySecret'] as String,
      setupIntentClientSecret: json['setupIntentClientSecret'] as String,
      merchantCountryCode: json['merchantCountryCode'] as String,
    );

// ignore: unused_element
Map<String, dynamic> _$UserPaymentSecretsResponseDtoToJson(
        UserPaymentSecretsResponseDto instance) =>
    <String, dynamic>{
      'publishableKey': instance.publishableKey,
      'customerId': instance.customerId,
      'customerEphemeralKeySecret': instance.customerEphemeralKeySecret,
      'setupIntentClientSecret': instance.setupIntentClientSecret,
      'merchantCountryCode': instance.merchantCountryCode,
    };
