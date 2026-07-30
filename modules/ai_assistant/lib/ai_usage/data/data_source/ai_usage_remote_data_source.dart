import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AiUsageRemoteDataSource {
  const AiUsageRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<AiUsageDto?> getUsage() async {
    final result = await _apiService.get<AiUsageResponse>(
      Endpoints.aiUsage,
      parser: ObjectParser(AiUsageResponse.fromJson),
    );
    return result.data;
  }

  Future<AiUsageDto?> reportUsage(AiUsageEventRequestDto request) async {
    final result = await _apiService.post<AiUsageResponse>(
      Endpoints.aiUsageEvents,
      body: request.toJson(),
      parser: ObjectParser(AiUsageResponse.fromJson),
    );
    return result.data;
  }
}
