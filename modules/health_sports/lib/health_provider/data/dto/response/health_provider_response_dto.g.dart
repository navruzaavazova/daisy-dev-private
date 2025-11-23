// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_provider_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthProviderResponseDto _$HealthProviderResponseDtoFromJson(
        Map<String, dynamic> json) =>
    HealthProviderResponseDto(
      id: (json['id'] as num).toInt(),
      provider: json['provider'] as String,
      providerDisplay: json['provider_display'] as String,
      isMain: json['is_main'] as bool,
      isSynced: json['is_synced'] as bool,
      syncedAt: json['synced_at'] == null
          ? null
          : DateTime.parse(json['synced_at'] as String),
      lastSyncedAt: json['last_synced_at'] == null
          ? null
          : DateTime.parse(json['last_synced_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$HealthProviderResponseDtoToJson(
        HealthProviderResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'provider': instance.provider,
      'provider_display': instance.providerDisplay,
      'is_main': instance.isMain,
      'is_synced': instance.isSynced,
      'synced_at': instance.syncedAt?.toIso8601String(),
      'last_synced_at': instance.lastSyncedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };
