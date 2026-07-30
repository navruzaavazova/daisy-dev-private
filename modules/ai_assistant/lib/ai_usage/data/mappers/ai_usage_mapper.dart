import 'package:ai_assistant/ai_assistant.dart';

extension AiUsageMapper on AiUsageDto {
  AiUsageModel toEntity() {
    return AiUsageModel(
      used: used ?? 0,
      limit: limit ?? 0,
      // Бэк не прислал вердикт — считаем, что можно: fail-open политика
      // гейта, юзера не блокируем из-за кривого ответа.
      allowed: allowed ?? true,
      isPro: isPro ?? false,
      resetsAt: resetsAt,
    );
  }
}
