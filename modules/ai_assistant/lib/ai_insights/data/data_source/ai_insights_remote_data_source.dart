import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AiInsightsRemoteDataSource {
  const AiInsightsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;
  Future<AiInsightsDto?> fetchAiInsights(int category) async {
    final result = await _apiService.get<AiInsightsResponse>(
      "${Endpoints.aiInsights}/$category/",
      parser: ObjectParser(
        AiInsightsResponse.fromJson,
      ),
    );
    return result.data;
  }
}
