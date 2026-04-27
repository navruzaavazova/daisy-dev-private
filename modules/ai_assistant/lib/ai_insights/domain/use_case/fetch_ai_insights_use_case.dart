import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class FetchAiInsightsUseCase
    extends UseCase<AiInsightsModel?, AiInsightsQueryUseCaseParams> {
  const FetchAiInsightsUseCase({
    required AiInsightsRepository repository,
  }) : _repository = repository;
  final AiInsightsRepository _repository;
  @override
  Future<AiInsightsModel?> makeRequest(AiInsightsQueryUseCaseParams params) {
    return _repository.fetchAiInsights(
      params,
    );
  }
}
