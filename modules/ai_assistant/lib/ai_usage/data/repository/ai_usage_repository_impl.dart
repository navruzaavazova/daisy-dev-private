import 'package:ai_assistant/ai_assistant.dart';

class AiUsageRepositoryImpl implements AiUsageRepository {
  const AiUsageRepositoryImpl({
    required AiUsageRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final AiUsageRemoteDataSource _remoteDataSource;

  @override
  Future<AiUsageModel> getUsage() async {
    final response = await _remoteDataSource.getUsage();
    // Пустое тело трактуем как безлимит, а не как ошибку: гейт fail-open,
    // и падать здесь значило бы запирать ИИ на кривом ответе.
    if (response == null) return const AiUsageModel(isPro: false);
    return response.toEntity();
  }
}
