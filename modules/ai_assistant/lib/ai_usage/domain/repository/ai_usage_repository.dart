import 'package:ai_assistant/ai_assistant.dart';

abstract interface class AiUsageRepository {
  Future<AiUsageModel> getUsage();

  Future<AiUsageModel> reportUsage(ReportAiUsageParams params);
}
