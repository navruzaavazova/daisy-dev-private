// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_subscription_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSubscriptionResponseDto _$CreateSubscriptionResponseDtoFromJson(
        Map<String, dynamic> json) =>
    CreateSubscriptionResponseDto(
      stripeCustomerId: json['stripe_customer_id'] as String,
      status: json['status'] as String,
      currentPeriodEnd: json['current_period_end'] as String,
      clientSecret: json['client_secret'] as String,
      message: json['message'] as String,
    );

// ignore: unused_element
Map<String, dynamic> _$CreateSubscriptionResponseDtoToJson(
        CreateSubscriptionResponseDto instance) =>
    <String, dynamic>{
      'stripe_customer_id': instance.stripeCustomerId,
      'status': instance.status,
      'current_period_end': instance.currentPeriodEnd,
      'client_secret': instance.clientSecret,
      'message': instance.message,
    };
