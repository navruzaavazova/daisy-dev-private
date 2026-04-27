// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_payment_secrets_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPaymentSecretsDto _$UserPaymentSecretsDtoFromJson(
        Map<String, dynamic> json) =>
    UserPaymentSecretsDto(
      publishableKey: json['publishableKey'] as String,
      customerId: json['customerId'] as String,
      customerEphemeralKeySecret: json['customerEphemeralKeySecret'] as String,
      setupIntentClientSecret: json['setupIntentClientSecret'] as String,
      merchantCountryCode: json['merchantCountryCode'] as String,
    );

Map<String, dynamic> _$UserPaymentSecretsDtoToJson(
        UserPaymentSecretsDto instance) =>
    <String, dynamic>{
      'publishableKey': instance.publishableKey,
      'customerId': instance.customerId,
      'customerEphemeralKeySecret': instance.customerEphemeralKeySecret,
      'setupIntentClientSecret': instance.setupIntentClientSecret,
      'merchantCountryCode': instance.merchantCountryCode,
    };
