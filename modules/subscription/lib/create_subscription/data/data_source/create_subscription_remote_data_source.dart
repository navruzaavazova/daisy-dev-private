import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionRemoteDataSource {
  const CreateSubscriptionRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<CreateSubscriptionResponseDto> create(
      CreateSubscriptionRequestDto request) async {
    return _apiService.post(
      Endpoints.subscriptionCreate,
      body: request.toJson(),
      parser: ObjectParser(
        CreateSubscriptionResponseDto.fromJson
      ),
    );
  }
  Future<UserPaymentSecretsResponseDto> getSecrets() async {
    return _apiService.post(
      Endpoints.subscriptionCreate,
      parser: ObjectParser(
        UserPaymentSecretsResponseDto.fromJson
      ),
      options: Options(
        headers: {
          'X-Stripe-Version': stripeAPIVersion
        }
      )
    );
  }
}
