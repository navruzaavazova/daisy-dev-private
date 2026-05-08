// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanResponse _$SubscriptionPlanResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionPlanResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SubscriptionPlanDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SubscriptionPlanResponseToJson(
        SubscriptionPlanResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
