// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_subscription_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSubscriptionResponse _$CreateSubscriptionResponseFromJson(
        Map<String, dynamic> json) =>
    CreateSubscriptionResponse(
      data: json['data'] == null
          ? null
          : CreateSubscriptionDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CreateSubscriptionResponseToJson(
        CreateSubscriptionResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
