import 'package:subscription/subscription.dart';

class CreateSubscriptionRepositoryImpl implements CreateSubscriptionRepository {
  const CreateSubscriptionRepositoryImpl(
      {required CreateSubscriptionRemoteDataSource remoteDataSource,
      required PaymentService paymentService})
      : _remoteDataSource = remoteDataSource,
        _paymentService = paymentService;

  final CreateSubscriptionRemoteDataSource _remoteDataSource;
  final PaymentService _paymentService;

  @override
  Future<CreateSubscriptionModel?> createSubscription(
      CreateSubscriptionUseCaseParams params) async {
    final response = await _remoteDataSource.create(
      CreateSubscriptionRequestDto(
        paymentMethodId: params.paymentMethodId,
      ),
    );
    if (response == null) {
      throw Exception('No data found');
    }
    return response.toEntity();
  }

  @override
  Future<UserPaymentSecretsModel?> getPaymentSecrets() async {
    final response = await _remoteDataSource.getSecrets();
    if (response == null) {
      throw Exception('No data found');
    }
    return response.toEntity();
  }

  @override
  Future<String?> cardPayResult() {
    final result = _paymentService.createPaymentMethodFromCard();
    return result;
  }

  @override
  Future<String?> platformPayResult(Map<String, dynamic> params) {
    final result = _paymentService.platformPayResult(
      params,
    );
    return result;
  }
}
