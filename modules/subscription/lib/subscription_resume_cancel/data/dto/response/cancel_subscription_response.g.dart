// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_subscription_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelSubscriptionResponse _$CancelSubscriptionResponseFromJson(
        Map<String, dynamic> json) =>
    CancelSubscriptionResponse(
      data: json['data'] == null
          ? null
          : CancelSubscriptionDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CancelSubscriptionResponseToJson(
        CancelSubscriptionResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
