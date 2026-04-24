import 'package:ai_assistant/ai_assistant.dart';

class AiInsightsModel {
  const AiInsightsModel({
    required this.category,
    this.insights,
    this.updatedAt,
  });
  final int category;
  final List<InsightsModel>? insights;
  final DateTime? updatedAt;
}
