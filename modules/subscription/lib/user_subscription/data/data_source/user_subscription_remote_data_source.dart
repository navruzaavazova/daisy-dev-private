import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class UserSubscriptionRemoteDataSource {
  const UserSubscriptionRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SubscriptionResultResponseDto> resume(
      ResumeSubscriptionRequestDto request) async {
    return _apiService.post(
      Endpoints.subscriptionResume,
      body: request.toJson(),
      parser: ObjectParser(
        SubscriptionResultResponseDto.fromJson
      ),
    );
  }
  Future<SubscriptionResultResponseDto> cancel(
      ResumeSubscriptionRequestDto request) async {
    return _apiService.post(
      Endpoints.subscriptionResume,
      body: request.toJson(),
      parser: ObjectParser(
        SubscriptionResultResponseDto.fromJson
      ),
    );
  }
}
