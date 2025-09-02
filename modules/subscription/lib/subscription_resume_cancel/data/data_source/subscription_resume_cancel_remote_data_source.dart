import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionResumeCancelRemoteDataSource {
  const SubscriptionResumeCancelRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ResumeSubscriptionResponseDto> resume(
      ) async {
    return _apiService.post(
      Endpoints.subscriptionResume,
      parser: ObjectParser(
        ResumeSubscriptionResponseDto.fromJson
      ),
    );
  }

  Future<CancelSubscriptionResponseDto> cancel(
      CancelSubscriptionRequestDto request) async {
    return _apiService.post(
      Endpoints.subscriptionCancel,
      body: request.toJson(),
      parser: ObjectParser(
        CancelSubscriptionResponseDto.fromJson
      ),
    );
  }
}
