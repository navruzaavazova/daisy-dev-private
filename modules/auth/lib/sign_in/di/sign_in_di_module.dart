import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class SignInDiModule extends BaseDiModule {
  const SignInDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SignInLocalDataSource>(
      () => SignInLocalDataSource(
        tokensStorage: getIt<TokensStorage>(),
      ),
    );
    getIt.registerFactory<SignInRemoteDataSource>(
      () => SignInRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<SignInRepository>(
      () => SignInRepositoryImpl(
        remoteDataSource: getIt<SignInRemoteDataSource>(),
        localDataSource: getIt<SignInLocalDataSource>(),
        googleAuthService: getIt<GoogleAuthService>(),
      ),
    );

    getIt.registerFactory<GoogleAuthService>(
      () => GoogleAuthService(),
    );

    getIt.registerFactory<SignInUseCase>(
      () => SignInUseCase(
        repository: getIt<SignInRepository>(),
      ),
    );

    getIt.registerFactory<GetGoogleTokenIdUseCase>(
      () => GetGoogleTokenIdUseCase(
        repository: getIt<SignInRepository>(),
      ),
    );
    getIt.registerFactory<GoogleAuthUseCase>(
      () => GoogleAuthUseCase(
        repository: getIt<SignInRepository>(),
      ),
    );

    getIt.registerFactory<SignInBloc>(
      () => SignInBloc(
        signInUseCase: getIt<SignInUseCase>(),
        getGoogleTokenIdUseCase: getIt<GetGoogleTokenIdUseCase>(),
        googleAuthUseCase: getIt<GoogleAuthUseCase>(),
      ),
    );


  }
}
