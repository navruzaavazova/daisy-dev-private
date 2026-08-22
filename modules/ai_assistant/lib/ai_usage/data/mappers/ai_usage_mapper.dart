import 'package:ai_assistant/ai_assistant.dart';

extension AiUsageMapper on AiUsageDto {
  AiUsageModel toEntity() => AiUsageModel(
        isPro: pro?.active ?? false,
        quota: aiQuota?.toEntity(),
      );
}

extension AiQuotaMapper on AiQuotaDto {
  /// Null, когда лимит не пришёл: без него `remaining` не посчитать, а
  /// считать это «ноль осталось» значило бы запереть юзера на кривом ответе.
  AiQuota? toEntity() {
    final limit = this.limit;
    if (limit == null) return null;
    return AiQuota(limit: limit, used: used ?? 0, resetsAt: resetsAt);
  }
}
