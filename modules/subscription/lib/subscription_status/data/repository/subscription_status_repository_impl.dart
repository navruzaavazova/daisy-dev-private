import 'package:subscription/subscription.dart';

class SubscriptionStatusRepositoryImpl implements SubscriptionStatusRepository {
  final SubscriptionStatusRemoteDataSource _remoteDataSource;

  SubscriptionStatusRepositoryImpl(
      {required SubscriptionStatusRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  @override
  Future<SubscriptionStatusModel> getSubscriptionStatus() async {
    final response = await _remoteDataSource.getSubscriptionStatus();
    return response.toEntity();
  }
}
