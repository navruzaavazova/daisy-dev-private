import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class VoiceAssistantDiModule extends BaseDiModule {
  const VoiceAssistantDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<AudioRecordService>(
      () => AudioRecordService(),
    );
    getIt.registerFactory<VoiceAssistantRemoteDataSource>(
      () => VoiceAssistantRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerFactory<VoiceAssistantLocalDataSource>(
      () => VoiceAssistantLocalDataSource(
        audioRecordService: getIt<AudioRecordService>(),
      ),
    );
    getIt.registerFactory<AiBackendService>(
      () => AiBackendService(
        apiService: getIt<ApiService>(),
        mutationSignal: getIt<MutationSignal>(),
      ),
    );

    getIt.registerFactory<AiBridgeService>(
      () => AiBridgeService(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<VoiceCrudRepository>(
      () => VoiceCrudRepositoryImpl(
        remoteDataSource: getIt<VoiceAssistantRemoteDataSource>(),
        localDataSource: getIt<VoiceAssistantLocalDataSource>(),
        aiBridgeService: getIt<AiBridgeService>(),
        aiBackendService: getIt<AiBackendService>(),
      ),
    );

    getIt.registerFactory<VoiceCrudUseCase>(
      () => VoiceCrudUseCase(
        repository: getIt<VoiceCrudRepository>(),
      ),
    );
    getIt.registerFactory<StartRecordUseCase>(
      () => StartRecordUseCase(
        repository: getIt<VoiceCrudRepository>(),
      ),
    );
    getIt.registerFactory<StopRecordUseCase>(
      () => StopRecordUseCase(
        repository: getIt<VoiceCrudRepository>(),
      ),
    );

    getIt.registerFactory<GetAmplitudeUseCase>(
      () => GetAmplitudeUseCase(
        repository: getIt<VoiceCrudRepository>(),
      ),
    );
    getIt.registerFactory<TextCrudUseCase>(
      () => TextCrudUseCase(
        repository: getIt<VoiceCrudRepository>(),
      ),
    );

    getIt.registerFactory<VoiceCrudBloc>(
      () => VoiceCrudBloc(
        voiceCrudUseCase: getIt<VoiceCrudUseCase>(),
      ),
    );
    getIt.registerFactory<TextCrudBloc>(
      () => TextCrudBloc(
        textCrudUseCase: getIt<TextCrudUseCase>(),
      ),
    );
    getIt.registerFactory<VoiceRecordBloc>(
      () => VoiceRecordBloc(
          // startRecordUseCase: getIt<StartRecordUseCase>(),
          // stopRecordUseCase: getIt<StopRecordUseCase>(),
          // getAmplitudeUseCase: getIt<GetAmplitudeUseCase>(),
          ),
    );
  }
}
