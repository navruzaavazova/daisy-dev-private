import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_insights_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class AiInsightsDto {
  const AiInsightsDto({
    required this.category,
    this.insights,
    this.updatedAt,
  });
  factory AiInsightsDto.fromJson(Map<String, dynamic> json) => _$AiInsightsDtoFromJson(json);

  final int category;
  final List<InsightsDto>? insights;
  final DateTime? updatedAt;
}
