import 'package:ai_assistant/ai_assistant.dart';

abstract interface class AiInsightsRepository {
  Future<AiInsightsModel?> fetchAiInsights(AiInsightsQueryUseCaseParams params);
}
