import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionResumeCancelRemoteDataSource {
  const SubscriptionResumeCancelRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  // Future<SubscriptionResultResponseDto> resume(
  //     ) async {
  //   return _apiService.post(
  //     Endpoints.subscriptionResume,
  //     parser: ObjectParser(
  //       SubscriptionResultResponseDto.fromJson
  //     ),
  //   );
  // }

  // Future<SubscriptionResultResponseDto> cancel(
  //     CancelSubscriptionRequestDto request) async {
  //   return _apiService.post(
  //     Endpoints.subscriptionCreate,
  //     body: request.toJson(),
  //     parser: ObjectParser(
  //       SubscriptionResultResponseDto.fromJson
  //     ),
  //   );
  // }
}
