import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SignUpFormDiModule extends BaseDiModule {
  const SignUpFormDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<SignUpFormBloc>(
      () => SignUpFormBloc(),
    );
  }
}
