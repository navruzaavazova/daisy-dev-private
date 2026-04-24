import 'package:ai_assistant/ai_assistant.dart';

extension InsightsMapper on InsightsDto {
  InsightsModel toEntity() {
    return InsightsModel(
      highlight: highlight,
      recommendation: recommendation,
    );
  }
}
