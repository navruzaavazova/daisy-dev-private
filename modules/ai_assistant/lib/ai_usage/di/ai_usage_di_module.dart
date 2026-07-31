import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AiUsageDiModule extends BaseDiModule {
  const AiUsageDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<AiUsageRemoteDataSource>(
      () => AiUsageRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<AiUsageRepository>(
      () => AiUsageRepositoryImpl(
        remoteDataSource: getIt<AiUsageRemoteDataSource>(),
      ),
    );
    getIt.registerFactory<CheckAiUsageUseCase>(
      () => CheckAiUsageUseCase(
        repository: getIt<AiUsageRepository>(),
      ),
    );
    getIt.registerFactory<ReportAiUsageUseCase>(
      () => ReportAiUsageUseCase(
        repository: getIt<AiUsageRepository>(),
      ),
    );
  }
}
