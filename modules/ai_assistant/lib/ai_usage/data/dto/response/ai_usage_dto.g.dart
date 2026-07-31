// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_usage_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiUsageDto _$AiUsageDtoFromJson(Map<String, dynamic> json) => AiUsageDto(
      used: (json['used'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      allowed: json['allowed'] as bool?,
      isPro: json['is_pro'] as bool?,
      resetsAt: json['resets_at'] == null
          ? null
          : DateTime.parse(json['resets_at'] as String),
    );

Map<String, dynamic> _$AiUsageDtoToJson(AiUsageDto instance) =>
    <String, dynamic>{
      'used': instance.used,
      'limit': instance.limit,
      'allowed': instance.allowed,
      'is_pro': instance.isPro,
      'resets_at': instance.resetsAt?.toIso8601String(),
    };
