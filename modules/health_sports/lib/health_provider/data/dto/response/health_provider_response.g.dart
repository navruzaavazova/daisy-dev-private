// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_provider_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthProviderResponse _$HealthProviderResponseFromJson(
        Map<String, dynamic> json) =>
    HealthProviderResponse(
      data: json['data'] == null
          ? null
          : HealthProviderDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$HealthProviderResponseToJson(
        HealthProviderResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
