import 'package:ai_assistant/ai_insights/ai_insights.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AiInsightsDiModule extends BaseDiModule {
  const AiInsightsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<AiInsightsRemoteDataSource>(
      () => AiInsightsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<AiInsightsRepository>(
      () => AiInsightsRepositoryImpl(
        remoteDataSource: getIt<AiInsightsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<FetchAiInsightsUseCase>(
      () => FetchAiInsightsUseCase(
        repository: getIt<AiInsightsRepository>(),
      ),
    );
    getIt.registerFactory<AiInsightsBloc>(
      () => AiInsightsBloc(
        fetchAiInsightsUseCase: getIt<FetchAiInsightsUseCase>(),
      ),
    );
  }
}
