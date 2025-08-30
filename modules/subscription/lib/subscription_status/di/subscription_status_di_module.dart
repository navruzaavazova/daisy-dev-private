import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusDiModule extends BaseDiModule {
  const SubscriptionStatusDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SubscriptionStatusRemoteDataSource>(
      () => SubscriptionStatusRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<SubscriptionStatusRepository>(
      () => SubscriptionStatusRepositoryImpl(
        remoteDataSource: getIt<SubscriptionStatusRemoteDataSource>(),
      ),
    );
    getIt.registerFactory<SubscriptionStatusUseCase>(
      () => SubscriptionStatusUseCase(
        repository: getIt<SubscriptionStatusRepository>(),
      ),
    );
    // getIt.registerFactory<CreateSubscriptionBloc>(
    //   () => CreateSubscriptionBloc(
    //     createSubscriptionUseCase: getIt<CreateSubscriptionUseCase>(),
    //   ),
    // );
  }
}
