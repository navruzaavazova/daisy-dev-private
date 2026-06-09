import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class HealthDiModule extends BaseDiModule {
  const HealthDiModule();

  @override
  void initModule(GetIt getIt) {
    const AppleHealthDiModule().initModule(getIt);
    const GoogleFitDiModule().initModule(getIt);
    const HealthProviderDiModule().initModule(getIt);
    if (!getIt.isRegistered<HealthDashboardService>()) {
      getIt.registerFactory<HealthDashboardService>(
        () => HealthDashboardService(
          appleHealthService: getIt<AppleHealthService>(),
          googleFitService: getIt<GoogleFitService>(),
          permissionStorage: getIt<HealthPermissionStorage>(),
        ),
      );
    }
    if (!getIt.isRegistered<HealthDashboardBloc>()) {
      getIt.registerFactory<HealthDashboardBloc>(
        () => HealthDashboardBloc(
          dashboardService: getIt<HealthDashboardService>(),
        ),
      );
    }
  }
}
