import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

/// Registers the self-contained voice-to-age stack used by
/// [OnboardingVoiceScreen]: recorder, backend AI-bridge client, and the
/// orchestrating cubit. Kept inside `auth` — no dependency on `ai_assistant` /
/// `flow_engine`.
class VoiceAgeDiModule extends BaseDiModule {
  const VoiceAgeDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt
      ..registerFactory<AgeAudioRecorder>(() => AgeAudioRecorder())
      ..registerFactory<AgeVoiceService>(
        () => AgeVoiceService(apiService: getIt<ApiService>()),
      )
      ..registerFactory<VoiceAgeCubit>(
        () => VoiceAgeCubit(
          recorder: getIt<AgeAudioRecorder>(),
          voice: getIt<AgeVoiceService>(),
        ),
      );
  }
}
