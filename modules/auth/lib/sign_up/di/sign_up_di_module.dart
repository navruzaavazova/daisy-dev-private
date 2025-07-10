import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class SignUpDiModule extends BaseDiModule {
  const SignUpDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SignUpLocalDataSource>(
      () => SignUpLocalDataSource(
      ),
    );
    getIt.registerFactory<SignUpRemoteDataSource>(
      () => SignUpRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<SignUpRepositoryImpl>(
      () => SignUpRepositoryImpl(
        remoteDataSource: getIt<SignUpRemoteDataSource>(),
        localDataSource: getIt<SignUpLocalDataSource>(),
      ),
    );

    getIt.registerFactory<SignUpUseCase>(
      () => SignUpUseCase(
        repository: getIt<SignUpRepository>(),
      ),
    );

    getIt.registerFactory<SignUpBloc>(
      () => SignUpBloc(
        signUpUseCase: getIt<SignUpUseCase>(),
      ),
    );
  }
}
