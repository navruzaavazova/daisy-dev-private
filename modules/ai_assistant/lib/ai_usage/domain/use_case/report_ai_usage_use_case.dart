import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class ReportAiUsageParams {
  const ReportAiUsageParams({
    required this.eventId,
    required this.category,
  });

  /// Идемпотентный ключ: один на сессию, бэк не считает дубли.
  final String eventId;

  /// Wire-форма категории флоу: `CategoryId.<x>.id`.
  final String category;
}

/// Репорт успешно завершённой ИИ-сессии — именно он тратит лимит.
class ReportAiUsageUseCase extends UseCase<AiUsageModel, ReportAiUsageParams> {
  const ReportAiUsageUseCase({
    required AiUsageRepository repository,
  }) : _repository = repository;

  final AiUsageRepository _repository;

  @override
  Future<AiUsageModel> makeRequest(ReportAiUsageParams params) =>
      _repository.reportUsage(params);
}
