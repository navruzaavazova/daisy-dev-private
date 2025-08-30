import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusRemoteDataSource {
  const SubscriptionStatusRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SubscriptionStatusResponseDto> getSubscriptionStatus() async {
    return _apiService.get(
      Endpoints.subscriptionCreate,
      parser: ObjectParser(SubscriptionStatusResponseDto.fromJson),
    );
  }
}
