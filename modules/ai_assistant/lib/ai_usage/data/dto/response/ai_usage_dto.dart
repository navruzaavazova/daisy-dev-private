import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_usage_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class AiUsageDto {
  const AiUsageDto({
    this.used,
    this.limit,
    this.allowed,
    this.isPro,
    this.resetsAt,
  });

  factory AiUsageDto.fromJson(Map<String, dynamic> json) =>
      _$AiUsageDtoFromJson(json);

  final int? used;
  final int? limit;
  final bool? allowed;
  final bool? isPro;
  final DateTime? resetsAt;
}
