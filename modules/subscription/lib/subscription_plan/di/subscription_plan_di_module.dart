import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPlanDiModule extends BaseDiModule {
  const SubscriptionPlanDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SubscriptionPlanRemoteDataSource>(
      () => SubscriptionPlanRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<SubscriptionPlanRepository>(
      () => SubscriptionPlanRepositoryImpl(
        remoteDataSource: getIt<SubscriptionPlanRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<SubscriptionPlanUseCase>(
      () => SubscriptionPlanUseCase(
        repository: getIt<SubscriptionPlanRepository>(),
      ),
    );

    getIt.registerFactory<SubscriptionPlanBloc>(
      () => SubscriptionPlanBloc(
        subscriptionPlanUseCase: getIt<SubscriptionPlanUseCase>(),
      ),
    );
  }
}
