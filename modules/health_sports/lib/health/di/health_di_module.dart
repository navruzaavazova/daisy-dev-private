import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class HealthDiModule extends BaseDiModule {
  @override
  void initModule(GetIt getIt) {
    const AppleHealthDiModule().initModule(getIt);
    const GoogleFitDiModule().initModule(getIt);
  }
}
