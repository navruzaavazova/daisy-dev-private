import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AiInsightsRemoteDataSource {
  const AiInsightsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;
  Future<AiInsightsResponseDto> fetchAiInsights(int category) {
    return _apiService.post(
      "${Endpoints.aiInsights}/$category",
      parser: ObjectParser(
        AiInsightsResponseDto.fromJson,
      ),
    );
  }
}
