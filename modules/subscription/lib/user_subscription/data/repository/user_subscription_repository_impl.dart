import 'package:subscription/subscription.dart';

class UserSubscriptionRepositoryImpl implements UserSubscriptionRepository {
  final UserSubscriptionRemoteDataSource _remoteDataSource;

  UserSubscriptionRepositoryImpl(
      {required UserSubscriptionRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

}
