import 'package:ai_assistant/ai_assistant.dart';
import 'package:ai_assistant/ai_insights/data/mapper/insights_mapper.dart';

extension AiInsightsMapper on AiInsightsResponseDto {
  AiInsightsModel toEntity() {
    return AiInsightsModel(
      category: category,
      insights: insights?.map((e) => e.toEntity()).toList(),
      updatedAt: updatedAt,
    );
  }
}