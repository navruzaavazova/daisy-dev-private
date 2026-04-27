import 'package:subscription/subscription.dart';
import 'package:subscription/subscription_resume_cancel/data/mappers/resume_subscription_mapper.dart';

class SubscriptionResumeCancelRepositoryImpl
    implements SubscriptionResumeCancelRepository {
  const SubscriptionResumeCancelRepositoryImpl(
      {required SubscriptionResumeCancelRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  final SubscriptionResumeCancelRemoteDataSource _remoteDataSource;

  @override
  Future<void> cancelSubscription(CancelSubscriptionUseCaseParams params) =>
      _remoteDataSource.cancel(
        CancelSubscriptionRequestDto(
          deferredCancellation: params.deferredCancellation,
        ),
      );

  @override
  Future<ResumeSubscriptionModel> resumeSubscription() async {
    final result = await _remoteDataSource.resume();
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
