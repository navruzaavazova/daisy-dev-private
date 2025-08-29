import 'package:subscription/subscription.dart';

class CreateSubscriptionRepositoryImpl implements CreateSubscriptionRepository {
  final CreateSubscriptionRemoteDataSource _remoteDataSource;

  CreateSubscriptionRepositoryImpl(
      {required CreateSubscriptionRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  @override
  Future<CreateSubscriptionModel> createSubscription(
      CreateSubscriptionUseCaseParams params) async {
    final response = await _remoteDataSource.create(
      CreateSubscriptionRequestDto(
        paymentMethodId: params.paymentMethodId,
      ),
    );
    return response.toEntity();
  }
}
