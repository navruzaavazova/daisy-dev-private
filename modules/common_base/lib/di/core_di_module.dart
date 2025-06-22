import 'package:common_base/common_base.dart';
import 'package:navigation/navigation.dart';
import 'package:talker/talker.dart';

class CoreDiModule extends BaseDiModule {
  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<AppRouter>(
      () => AppRouter(),
    );

    getIt.registerLazySingleton<Talker>(
      () => Talker(
        settings: TalkerSettings(),
      ),
    );
  }
}
