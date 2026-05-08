// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionStatusResponse _$SubscriptionStatusResponseFromJson(
        Map<String, dynamic> json) =>
    SubscriptionStatusResponse(
      data: json['data'] == null
          ? null
          : SubscriptionStatusDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SubscriptionStatusResponseToJson(
        SubscriptionStatusResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
