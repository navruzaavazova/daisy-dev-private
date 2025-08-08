import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';

class SocialAuthDiModule extends BaseDiModule {
  const SocialAuthDiModule();
  @override
  void initModule(GetIt getIt) {

    getIt.registerFactory<SetUpcomingExpenseEvent>(
      () => SetUpcomingExpenseEvent(
       
      ),
    );
  }
}
