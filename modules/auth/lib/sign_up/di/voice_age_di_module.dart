import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

/// Registers the self-contained voice-to-age stack used by
/// [OnboardingVoiceScreen]: recorder, OpenAI client, and the orchestrating
/// cubit. Kept inside `auth` — no dependency on `ai_assistant` / `flow_engine`.
class VoiceAgeDiModule extends BaseDiModule {
  const VoiceAgeDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt
      ..registerFactory<AgeAudioRecorder>(() => AgeAudioRecorder())
      ..registerFactory<AgeVoiceService>(() {
        const apiKey = String.fromEnvironment('OPENAI_API_KEY');
        if (apiKey.isEmpty) {
          throw StateError(
            'OPENAI_API_KEY is not set. Pass it via --dart-define '
            '(or --dart-define-from-file=secrets.json) when running the app.',
          );
        }
        return AgeVoiceService(apiKey: apiKey);
      })
      ..registerFactory<VoiceAgeCubit>(
        () => VoiceAgeCubit(
          recorder: getIt<AgeAudioRecorder>(),
          voice: getIt<AgeVoiceService>(),
        ),
      );
  }
}
