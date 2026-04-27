import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionRemoteDataSource {
  const CreateSubscriptionRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<CreateSubscriptionDto?> create(
      CreateSubscriptionRequestDto request) async {
    final result = await _apiService.post<CreateSubscriptionResponse>(
      Endpoints.subscriptionCreate,
      body: request.toJson(),
      parser: ObjectParser(CreateSubscriptionResponse.fromJson),
    );
    return result.data;
  }

  Future<UserPaymentSecretsDto?> getSecrets() async {
    final result = await _apiService.post<UserPaymentSecretsResponse>(Endpoints.stripeSecrets,
        parser: ObjectParser(UserPaymentSecretsResponse.fromJson),
        options: Options(headers: {'X-Stripe-Version': stripeAPIVersion}));

    return result.data;
  }
}
