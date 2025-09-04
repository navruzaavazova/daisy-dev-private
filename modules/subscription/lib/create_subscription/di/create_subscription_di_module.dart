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
    getIt.registerLazySingleton<PaymentService>(
      () => PaymentService(),
    );
    getIt.registerFactory<CreateSubscriptionRepository>(
      () => CreateSubscriptionRepositoryImpl(
        remoteDataSource: getIt<CreateSubscriptionRemoteDataSource>(),
        paymentService: getIt<PaymentService>(),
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
    getIt.registerFactory<CardPayResultUseCase>(
      () => CardPayResultUseCase(
        repository: getIt<CreateSubscriptionRepository>(),
      ),
    );
    getIt.registerFactory<PlatformPayResultUseCase>(
      () => PlatformPayResultUseCase(
        repository: getIt<CreateSubscriptionRepository>(),
      ),
    );
    getIt.registerFactory<CreateSubscriptionBloc>(
      () => CreateSubscriptionBloc(
        createSubscriptionUseCase: getIt<CreateSubscriptionUseCase>(),
        cardPayResultUseCase: getIt<CardPayResultUseCase>(),
        platformPayResultUseCase: getIt<PlatformPayResultUseCase>(),
      ),
    );
  }
}
