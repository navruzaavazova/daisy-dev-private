import 'package:subscription/subscription.dart';

class SubscriptionStatusRepositoryImpl implements SubscriptionStatusRepository {

  const SubscriptionStatusRepositoryImpl(
      {required SubscriptionStatusRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  final SubscriptionStatusRemoteDataSource _remoteDataSource;
  @override
  Future<SubscriptionStatusModel> getSubscriptionStatus() async {
    final response = await _remoteDataSource.getSubscriptionStatus();
    return response.toEntity();
  }
}
