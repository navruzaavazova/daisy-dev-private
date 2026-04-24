// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_subscription_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSubscriptionDto _$CreateSubscriptionDtoFromJson(
        Map<String, dynamic> json) =>
    CreateSubscriptionDto(
      stripeSubscriptionId: json['stripe_subscription_id'] as String,
      status: json['status'] as String,
      currentPeriodEnd: json['current_period_end'] as String,
    );

Map<String, dynamic> _$CreateSubscriptionDtoToJson(
        CreateSubscriptionDto instance) =>
    <String, dynamic>{
      'stripe_subscription_id': instance.stripeSubscriptionId,
      'status': instance.status,
      'current_period_end': instance.currentPeriodEnd,
    };
