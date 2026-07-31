import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

/// Проверка лимита перед входом в ИИ-взаимодействие. Ничего не тратит.
class CheckAiUsageUseCase extends UseCase<AiUsageModel, NoParams> {
  const CheckAiUsageUseCase({
    required AiUsageRepository repository,
  }) : _repository = repository;

  final AiUsageRepository _repository;

  @override
  Future<AiUsageModel> makeRequest(NoParams params) => _repository.getUsage();
}
