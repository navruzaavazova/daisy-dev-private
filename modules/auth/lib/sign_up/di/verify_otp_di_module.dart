import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class VerifyOtpDiModule extends BaseDiModule {
  const VerifyOtpDiModule()
      : super(
          dependencies: const [
            SignUpDiModule(),
            SignInDiModule(),
          ],
        );
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<VerifyOtpUseCase>(
      () => VerifyOtpUseCase(
        repository: getIt<SignUpRepository>(),
      ),
    );

    getIt.registerFactory<ResendOtpUseCase>(
      () => ResendOtpUseCase(
        repository: getIt<SignUpRepository>(),
      ),
    );

    getIt.registerFactory<VerifyCodeBloc>(
      () => VerifyCodeBloc(
        verifyOtpUseCase: getIt.get<VerifyOtpUseCase>(),
        resendOtpUseCase: getIt.get<ResendOtpUseCase>(),
        signInUseCase: getIt.get<SignInUseCase>(),
        localStorage: getIt.get<LocalStorage>(),
      ),
    );
  }
}
