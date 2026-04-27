import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPlanRemoteDataSource {
  const SubscriptionPlanRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;
  final ApiService _apiService;

  Future<List<SubscriptionPlanDto>?> plans() async {
    final result = await _apiService.get<SubscriptionPlanResponse>(
      Endpoints.stripePrice,
      parser: ObjectParser(
        SubscriptionPlanResponse.fromJson,
      ),
    );
    return result.data;
  }
}
