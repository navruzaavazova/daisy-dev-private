import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

class ProfileDiModule extends BaseDiModule {
  const ProfileDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<ProfileRepository>(
      () => ProfileRepository(
        : getIt<ApiService>(),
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
