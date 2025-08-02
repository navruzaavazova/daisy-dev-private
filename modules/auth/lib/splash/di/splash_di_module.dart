import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SplashDiModule extends BaseDiModule {
  const SplashDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SplashLocalDataSource>(
      () => SplashLocalDataSource(
        tokensStorage: getIt<TokensStorage>(),
      ),
    );
    getIt.registerFactory<SplashRepository>(
      () => SplashRepositoryImpl(
        splashLocalDataSource: getIt<SplashLocalDataSource>(),

      ),
    );

    getIt.registerFactory<ReadTokenUseCase>(
      () => ReadTokenUseCase(
        repository: getIt<SplashRepository>(),
      ),
    );


    getIt.registerFactory<SplashBloc>(
      () => SplashBloc(
        readTokenUseCase: getIt<ReadTokenUseCase>(),
      ),
    );
  }
}
