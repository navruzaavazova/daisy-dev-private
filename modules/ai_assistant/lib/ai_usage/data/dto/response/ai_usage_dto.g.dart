// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_usage_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiUsageDto _$AiUsageDtoFromJson(Map<String, dynamic> json) => AiUsageDto(
      pro: json['pro'] == null ? null : AiProDto.fromJson(json['pro'] as Map<String, dynamic>),
      aiQuota: json['ai_quota'] == null ? null : AiQuotaDto.fromJson(json['ai_quota'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AiUsageDtoToJson(AiUsageDto instance) => <String, dynamic>{
      'pro': instance.pro,
      'ai_quota': instance.aiQuota,
    };

AiProDto _$AiProDtoFromJson(Map<String, dynamic> json) => AiProDto(
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$AiProDtoToJson(AiProDto instance) => <String, dynamic>{
      'active': instance.active,
    };

AiQuotaDto _$AiQuotaDtoFromJson(Map<String, dynamic> json) => AiQuotaDto(
      limit: (json['limit'] as num?)?.toInt(),
      used: (json['used'] as num?)?.toInt(),
      resetsAt: json['resets_at'] == null ? null : DateTime.parse(json['resets_at'] as String),
    );

Map<String, dynamic> _$AiQuotaDtoToJson(AiQuotaDto instance) => <String, dynamic>{
      'limit': instance.limit,
      'used': instance.used,
      'resets_at': instance.resetsAt?.toIso8601String(),
    };
