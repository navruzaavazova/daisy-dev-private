import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class HelpSupportRemoteDataSource {
  const HelpSupportRemoteDataSource({required ApiService apiService}) : _apiService = apiService;

  final ApiService _apiService;

  Future<List<FaqItemDto>?> getFaq() async {
    final result = await _apiService.get<FaqResponse>(
      Endpoints.supportFaq,
      parser: ObjectParser(
        FaqResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<void> sendSupportRequest(SupportRequestDto request) async {
    await _apiService.post<SupportRequestResponse>(
      Endpoints.supportRequests,
      body: request.toJson(),
      parser: ObjectParser(
        SupportRequestResponse.fromJson,
      ),
    );
  }
}
