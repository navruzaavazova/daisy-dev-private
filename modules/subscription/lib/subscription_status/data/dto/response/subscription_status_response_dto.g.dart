// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_status_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionStatusResponseDto _$SubscriptionStatusResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SubscriptionStatusResponseDto(
      stripeCustomerId: json['stripe_customer_id'] as String?,
      stripeSubscriptionId: json['stripe_subscription_id'] as String?,
      status: json['status'] as String?,
      currentPeriodEnd: json['current_period_end'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

// ignore: unused_element
Map<String, dynamic> _$SubscriptionStatusResponseDtoToJson(
        SubscriptionStatusResponseDto instance) =>
    <String, dynamic>{
      'stripe_customer_id': instance.stripeCustomerId,
      'stripe_subscription_id': instance.stripeSubscriptionId,
      'status': instance.status,
      'current_period_end': instance.currentPeriodEnd,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
