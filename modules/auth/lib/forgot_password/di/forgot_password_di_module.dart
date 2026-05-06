import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ForgotPasswordDiModule extends BaseDiModule {
  const ForgotPasswordDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<ForgotPasswordRemoteDataSource>(
      () => ForgotPasswordRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<ForgotPasswordRepository>(
      () => ForgotPasswordRepositoryImpl(
        remoteDataSource: getIt<ForgotPasswordRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<SendOtpUseCase>(
      () => SendOtpUseCase(
        repository: getIt<ForgotPasswordRepository>(),
      ),
    );

    getIt.registerFactory<VerifyResetOtpUseCase>(
      () => VerifyResetOtpUseCase(
        repository: getIt<ForgotPasswordRepository>(),
      ),
    );
    getIt.registerFactory<ResetPasswordUseCase>(
      () => ResetPasswordUseCase(
        repository: getIt<ForgotPasswordRepository>(),
      ),
    );

    getIt.registerFactory<ForgotPasswordBloc>(
      () => ForgotPasswordBloc(
        sendOtpUseCase: getIt<SendOtpUseCase>(),
      ),
    );
    getIt.registerFactory<VerifyOtpBloc>(
      () => VerifyOtpBloc(
        verifyResetOtpUseCase: getIt<VerifyResetOtpUseCase>(),
      ),
    );

    getIt.registerFactory<ResetPasswordBloc>(
      () => ResetPasswordBloc(
        resetPasswordUseCase: getIt<ResetPasswordUseCase>(),
      ),
    );
  }
}
