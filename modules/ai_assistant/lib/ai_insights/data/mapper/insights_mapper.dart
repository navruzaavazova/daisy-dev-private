import 'package:ai_assistant/ai_assistant.dart';

extension InsightsMapper on InsightsResponseDto {
  InsightsModel toEntity() {
    return InsightsModel(
      highlight: highlight,
      recommendation: recommendation,
    );
  }
}