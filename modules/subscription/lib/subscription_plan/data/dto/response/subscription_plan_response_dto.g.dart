// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanResponseDto _$SubscriptionPlanResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SubscriptionPlanResponseDto(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String,
      interval: json['interval'] as String,
      trialPeriodDays: (json['trial_period_days'] as num?)?.toInt(),
      description: json['description'] as String,
    );

// ignore: unused_element
Map<String, dynamic> _$SubscriptionPlanResponseDtoToJson(
        SubscriptionPlanResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'amount': instance.amount,
      'currency': instance.currency,
      'interval': instance.interval,
      'trial_period_days': instance.trialPeriodDays,
      'description': instance.description,
    };
