import 'package:ai_assistant/ai_assistant.dart';

class AiInsightsRepositoryImpl implements AiInsightsRepository {
  const AiInsightsRepositoryImpl({
    required AiInsightsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  final AiInsightsRemoteDataSource _remoteDataSource;
  @override
  Future<AiInsightsModel> fetchAiInsights(AiInsightsQueryUseCaseParams params) {
    final result = _remoteDataSource.fetchAiInsights(
      params.category,
    );
    return result.then(
      (value) => AiInsightsModel(
        category: value.category,
        insights: value.insights
            ?.map(
              (e) => InsightsModel(
                highlight: e.highlight,
                recommendation: e.recommendation,
              ),
            )
            .toList(),
        updatedAt: value.updatedAt,
      ),
    );

  }
}
