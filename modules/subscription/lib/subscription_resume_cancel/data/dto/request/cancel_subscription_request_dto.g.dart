// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_subscription_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

// ignore: unused_element
CancelSubscriptionRequestDto _$CancelSubscriptionRequestDtoFromJson(
        Map<String, dynamic> json) =>
    CancelSubscriptionRequestDto(
      deferredCancellation: json['deferred_cancellation'] as bool,
    );

Map<String, dynamic> _$CancelSubscriptionRequestDtoToJson(
        CancelSubscriptionRequestDto instance) =>
    <String, dynamic>{
      'deferred_cancellation': instance.deferredCancellation,
    };
