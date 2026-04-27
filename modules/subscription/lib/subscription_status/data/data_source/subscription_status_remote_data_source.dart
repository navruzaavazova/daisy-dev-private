import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusRemoteDataSource {
  const SubscriptionStatusRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<SubscriptionStatusDto?> getSubscriptionStatus() async {
    final result = await _apiService.get<SubscriptionStatusResponse>(
      Endpoints.subscriptionCreate,
      parser: ObjectParser(SubscriptionStatusResponse.fromJson),
    );
    return result.data;
  }
}
