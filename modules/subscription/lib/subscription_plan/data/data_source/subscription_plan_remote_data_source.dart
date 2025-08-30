import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPlanRemoteDataSource {
  final ApiService _apiService;

  const SubscriptionPlanRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  Future<List<SubscriptionPlanResponseDto>> plans() async {
    return _apiService.get(
      Endpoints.stripePrice,
      parser: ListParser(
        (json) => SubscriptionPlanResponseDto.fromJson(json),
      ),
    );
  }
}
