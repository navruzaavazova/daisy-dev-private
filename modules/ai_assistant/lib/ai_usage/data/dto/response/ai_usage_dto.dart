import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_usage_dto.g.dart';

/// Тело `GET /billing/revenuecat/entitlements/`.
///
/// Оба поля nullable, и `aiQuota` особенно: **null означает безлимит**
/// (у Pro-пользователя квоты нет), а не «данные не пришли».
@JsonSerializable(fieldRename: FieldRename.snake)
class AiUsageDto {
  const AiUsageDto({
    this.pro,
    this.aiQuota,
  });

  factory AiUsageDto.fromJson(Map<String, dynamic> json) => _$AiUsageDtoFromJson(json);

  final AiProDto? pro;
  final AiQuotaDto? aiQuota;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class AiProDto {
  const AiProDto({this.active});

  factory AiProDto.fromJson(Map<String, dynamic> json) => _$AiProDtoFromJson(json);

  final bool? active;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class AiQuotaDto {
  const AiQuotaDto({
    this.limit,
    this.used,
    this.resetsAt,
  });

  factory AiQuotaDto.fromJson(Map<String, dynamic> json) => _$AiQuotaDtoFromJson(json);

  final int? limit;
  final int? used;
  final DateTime? resetsAt;
}
