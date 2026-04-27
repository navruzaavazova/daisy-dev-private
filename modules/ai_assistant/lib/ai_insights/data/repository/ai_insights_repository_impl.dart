import 'package:ai_assistant/ai_assistant.dart';

class AiInsightsRepositoryImpl implements AiInsightsRepository {
  const AiInsightsRepositoryImpl({
    required AiInsightsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  final AiInsightsRemoteDataSource _remoteDataSource;
  @override
  Future<AiInsightsModel?> fetchAiInsights(
      AiInsightsQueryUseCaseParams params) async {
    final value = await _remoteDataSource.fetchAiInsights(params.category);

    if (value == null) return null;

    return AiInsightsModel(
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
    );
  }
}
