// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resume_subscription_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResumeSubscriptionResponse _$ResumeSubscriptionResponseFromJson(
        Map<String, dynamic> json) =>
    ResumeSubscriptionResponse(
      data: json['data'] == null
          ? null
          : ResumeSubscriptionDto.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ResumeSubscriptionResponseToJson(
        ResumeSubscriptionResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
