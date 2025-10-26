import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class VerifyTokenDiModule extends BaseDiModule {
  const VerifyTokenDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<VerifyTokenLocalDataSource>(
      () => VerifyTokenLocalDataSource(
        tokensStorage: getIt<TokensStorage>(),
      ),
    );
    getIt.registerFactory<VerifyTokenRemoteDataSource>(
      () => VerifyTokenRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<VerifyTokenRepository>(
      () => VerifyTokenRepositoryImpl(
        remoteDataSource: getIt<VerifyTokenRemoteDataSource>(),
        localDataSource: getIt<VerifyTokenLocalDataSource>(),
      ),
    );

    getIt.registerFactory<VerifyTokenUseCase>(
      () => VerifyTokenUseCase(
        repository: getIt<VerifyTokenRepository>(),
      ),
    );

    getIt.registerFactory<VerifyTokenBloc>(
      () => VerifyTokenBloc(
        verifyTokenUseCase: getIt<VerifyTokenUseCase>(),
        tokensStorage: getIt<TokensStorage>(),
      ),
    );
  }
}
