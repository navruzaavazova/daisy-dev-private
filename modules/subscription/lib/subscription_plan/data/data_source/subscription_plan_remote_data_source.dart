import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPlanRemoteDataSource {

  const SubscriptionPlanRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;
  final ApiService _apiService;

  Future<List<SubscriptionPlanResponseDto>> plans() async {
    return _apiService.get(
      Endpoints.stripePrice,
      parser: ListParser(
        (json) => SubscriptionPlanResponseDto.fromJson(json),
      ),
    );
  }
}
