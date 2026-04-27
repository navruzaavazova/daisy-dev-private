// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_provider_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthProviderResponse _$HealthProviderResponseFromJson(
        Map<String, dynamic> json) =>
    HealthProviderResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => HealthProviderDto.fromJson(e as Map<String, dynamic>))
          .toList(),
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
