import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:subscription/revenue_cat/domain/use_case/show_paywall_use_case.dart';
import 'package:subscription/revenue_cat/presentation/bloc/revenue_cat_bloc.dart';
import 'package:subscription/revenue_cat/presentation/paywall_coordinator.dart';
import 'package:subscription/revenue_cat/service/revenue_cat_service.dart';

class RevenueCatDiModule extends BaseDiModule {
  const RevenueCatDiModule();

  @override
  void initModule(GetIt getIt) {
    // Singleton: SDK конфигурируется один раз, слушатель CustomerInfo живёт
    // внутри инстанса на всё время работы приложения.
    getIt.registerLazySingleton<RevenueCatService>(
      () => RevenueCatServiceImpl(
        apiKey: const String.fromEnvironment('REVENUECAT_IOS_API_KEY'),
      ),
    );

    getIt.registerFactory<ShowPaywallUseCase>(
      () => ShowPaywallUseCase(service: getIt<RevenueCatService>()),
    );

    getIt.registerLazySingleton<PaywallCoordinator>(
      () => PaywallCoordinator(
        showPaywallUseCase: getIt<ShowPaywallUseCase>(),
      ),
    );

    // Singleton: блок живёт всё время работы приложения — держит подписки на
    // сигнал сессии и на обновления CustomerInfo от SDK.
    getIt.registerLazySingleton<RevenueCatBloc>(
      () => RevenueCatBloc(
        service: getIt<RevenueCatService>(),
        userSessionSignal: getIt<UserSessionSignal>(),
      ),
    );
  }
}
