import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_insights_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class AiInsightsResponseDto {
  const AiInsightsResponseDto({
    required this.category,
    this.insights,
    this.updatedAt,

  });
  factory AiInsightsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AiInsightsResponseDtoFromJson(json);

    final int category;
    final List<InsightsResponseDto>? insights;
    final DateTime? updatedAt;
}