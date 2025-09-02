import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionDiModule extends BaseDiModule {
  const CreateSubscriptionDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<CreateSubscriptionRemoteDataSource>(
      () => CreateSubscriptionRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<CreateSubscriptionRepository>(
      () => CreateSubscriptionRepositoryImpl(
        remoteDataSource: getIt<CreateSubscriptionRemoteDataSource>(),
      ),
    );
    getIt.registerFactory<CreateSubscriptionUseCase>(
      () => CreateSubscriptionUseCase(
        repository: getIt<CreateSubscriptionRepository>(),
      ),
    );
     getIt.registerFactory<UserPaymentSecretsUseCase>(
      () => UserPaymentSecretsUseCase(
        repository: getIt<CreateSubscriptionRepository>(),
      ),
    );
    getIt.registerFactory<CreateSubscriptionBloc>(
      () => CreateSubscriptionBloc(
        createSubscriptionUseCase: getIt<CreateSubscriptionUseCase>(),
        paymentSecretsUseCase: getIt<UserPaymentSecretsUseCase>(),
      ),
    );
  }
}
