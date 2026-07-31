import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

class AccountOptionsDiModule extends BaseDiModule {
  const AccountOptionsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<AccountOptionsLocalDataSource>(
      () => AccountOptionsLocalDataSource(
        tokensStorage: getIt<TokensStorage>(),
        localStorage: getIt<LocalStorage>(),
      ),
    );

    getIt.registerFactory<AccountOptionsRemoteDataSource>(
      () => AccountOptionsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<AccountOptionsRepository>(
      () => AccountOptionsRepositoryImpl(
        localDataSource: getIt<AccountOptionsLocalDataSource>(),
        remoteDataSource: getIt<AccountOptionsRemoteDataSource>(),
      ),
    );

    // Health module may not have been initialized yet (user could log out
    // without ever opening Health), so register the storage here too — it
    // only wraps the globally-available LocalStorage.
    if (!getIt.isRegistered<HealthSyncSourceStorage>()) {
      getIt.registerFactory<HealthSyncSourceStorage>(
        () => HealthSyncSourceStorage(
          localStorage: getIt<LocalStorage>(),
        ),
      );
    }

    getIt.registerFactory<LogOutUseCase>(
      () => LogOutUseCase(
        repository: getIt<TokenRepository>(),
        healthSyncStorage: getIt<HealthSyncSourceStorage>(),
        accountRepository: getIt<AccountOptionsRepository>(),
        localStorage: getIt<LocalStorage>(),
        userSessionSignal: getIt<UserSessionSignal>(),
      ),
    );

    getIt.registerFactory<LogOutBloc>(
      () => LogOutBloc(
        logOutUseCase: getIt<LogOutUseCase>(),
      ),
    );
  }
}
