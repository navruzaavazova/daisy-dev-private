import 'package:ai_assistant/ai_assistant.dart';

class AiUsageRepositoryImpl implements AiUsageRepository {
  const AiUsageRepositoryImpl({
    required AiUsageRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final AiUsageRemoteDataSource _remoteDataSource;

  @override
  Future<AiUsageModel> getUsage() async {
    final response = await _remoteDataSource.getUsage();
    if (response == null) {
      throw Exception('No data found');
    }
    return response.toEntity();
  }

  @override
  Future<AiUsageModel> reportUsage(ReportAiUsageParams params) async {
    final response = await _remoteDataSource.reportUsage(
      AiUsageEventRequestDto(
        eventId: params.eventId,
        category: params.category,
        occurredAt: DateTime.now().toUtc(),
      ),
    );
    if (response == null) {
      throw Exception('No data found');
    }
    return response.toEntity();
  }
}
