import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';


class SubscriptionResumeCancelDiModule extends BaseDiModule {
  const SubscriptionResumeCancelDiModule();
  @override
  void initModule(GetIt getIt) {

    getIt.registerFactory<SubscriptionResumeCancelRemoteDataSource>(
      () => SubscriptionResumeCancelRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<SubscriptionResumeCancelRepository>(
      () => SubscriptionResumeCancelRepositoryImpl(
        remoteDataSource: getIt<SubscriptionResumeCancelRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CancelSubscriptionUseCase>(
      () => CancelSubscriptionUseCase(
        repository: getIt<SubscriptionResumeCancelRepository>(),
      ),
    );
    getIt.registerFactory<ResumeSubscriptionUseCase>(
      () => ResumeSubscriptionUseCase(
        repository: getIt<SubscriptionResumeCancelRepository>(),
      ),
    );

    getIt.registerFactory<CancelSubscriptionBloc>(
      () => CancelSubscriptionBloc(
        cancelUseCase: getIt<CancelSubscriptionUseCase>(),
      ),
    );


    getIt.registerFactory<ResumeSubscriptionBloc>(
      () => ResumeSubscriptionBloc(
        resumeSubscriptionUseCase: getIt<ResumeSubscriptionUseCase>(),
      ),
    );
  }
}
