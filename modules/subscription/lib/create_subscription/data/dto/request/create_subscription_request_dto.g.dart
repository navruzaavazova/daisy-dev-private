// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_subscription_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

// ignore: unused_element
CreateSubscriptionRequestDto _$CreateSubscriptionRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CreateSubscriptionRequestDto(
      paymentMethodId: json['payment_method_id'] as String,
    );

Map<String, dynamic> _$CreateSubscriptionRequestDtoToJson(
        CreateSubscriptionRequestDto instance) =>
    <String, dynamic>{
      'payment_method_id': instance.paymentMethodId,
    };
