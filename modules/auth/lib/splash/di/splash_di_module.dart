import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:tokens/tokens.dart';

class SplashDiModule extends BaseDiModule {
  const SplashDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<CheckSessionUseCase>(
      () => CheckSessionUseCase(
        repository: getIt<TokenRepository>(),
      ),
    );

    getIt.registerFactory<SplashBloc>(
      () => SplashBloc(
        checkSessionUseCase: getIt<CheckSessionUseCase>(),
      ),
    );
  }
}
