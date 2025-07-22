import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class SocialAuthDiModule extends BaseDiModule {
  const SocialAuthDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SocialAuthLocalDataSource>(
      () => SocialAuthLocalDataSource(
        tokensStorage: getIt<TokensStorage>(),
      ),
    );

    getIt.registerFactory<SocialAuthRemoteDataSource>(
      () => SocialAuthRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
     getIt.registerFactory<AppleAuthService>(
      () => AppleAuthService(),
    );

    getIt.registerFactory<SocialAuthRepository>(
      () => SocialAuthRepositoryImpl(
        remoteDataSource: getIt<SocialAuthRemoteDataSource>(),
        localDataSource: getIt<SocialAuthLocalDataSource>(),
        googleAuthService: getIt<GoogleAuthService>(),
        appleAuthService: getIt<AppleAuthService>(),
      ),
    );

    getIt.registerFactory<GoogleAuthService>(
      () => GoogleAuthService(),
    );

    getIt.registerFactory<GoogleAuthUseCase>(
      () => GoogleAuthUseCase(
        repository: getIt<SocialAuthRepository>(),
      ),
    );

    getIt.registerFactory<GetGoogleTokenIdUseCase>(
      () => GetGoogleTokenIdUseCase(
        repository: getIt<SocialAuthRepository>(),
      ),
    );

    getIt.registerFactory<AppleAuthUseCase>(
      () => AppleAuthUseCase(
        repository: getIt<SocialAuthRepository>(),
      ),
    );
    getIt.registerFactory<GetAppleDataUseCase>(
      () => GetAppleDataUseCase(
        repository: getIt<SocialAuthRepository>(),
      ),
    );

    getIt.registerFactory<SocialAuthBloc>(
      () => SocialAuthBloc(
        getGoogleTokenIdUseCase: getIt<GetGoogleTokenIdUseCase>(),
        googleAuthUseCase: getIt<GoogleAuthUseCase>(),
        appleAuthUseCase: getIt<AppleAuthUseCase>(),
        getAppleData: getIt<GetAppleDataUseCase>(),
      ),
    );
  }
}
