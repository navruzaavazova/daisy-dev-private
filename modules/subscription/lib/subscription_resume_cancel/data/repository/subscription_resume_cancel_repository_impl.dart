import 'package:subscription/subscription.dart';

class SubscriptionResumeCancelRepositoryImpl implements SubscriptionResumeCancelRepository {
  final SubscriptionResumeCancelRemoteDataSource _remoteDataSource;

  SubscriptionResumeCancelRepositoryImpl(
      {required SubscriptionResumeCancelRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

}
