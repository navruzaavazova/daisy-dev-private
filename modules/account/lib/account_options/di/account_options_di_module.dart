import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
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

    getIt.registerFactory<LogOutUseCase>(
      () => LogOutUseCase(
        repository: getIt<TokenRepository>(),
      ),
    );

    getIt.registerFactory<LogOutBloc>(
      () => LogOutBloc(
        logOutUseCase: getIt<LogOutUseCase>(),
      ),
    );
  }
}
