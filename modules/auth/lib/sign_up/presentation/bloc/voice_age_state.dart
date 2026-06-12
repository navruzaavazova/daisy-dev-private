part of 'voice_age_cubit.dart';

/// Why a voice age capture failed. The cubit stays free of localization — the
/// screen maps each reason to a localized message.
enum VoiceAgeFailure {
  /// Microphone permission was denied.
  permissionDenied,

  /// Whisper / OpenAI request threw.
  transcriptionFailed,

  /// Got a transcript but no usable age in it.
  notRecognized,
}

/// Drives the mic button + status text on [OnboardingVoiceScreen]. The
/// recognized age itself is delivered separately via [VoiceAgeCubit.ages] (a
/// one-shot signal), so the state only describes "what's happening now".
sealed class VoiceAgeState {
  const VoiceAgeState();

  /// Mic is busy (recording or transcribing) — the button should reflect it
  /// and ignore extra taps.
  bool get isBusy => false;
}

class VoiceAgeIdle extends VoiceAgeState {
  const VoiceAgeIdle();
}

class VoiceAgeRecording extends VoiceAgeState {
  const VoiceAgeRecording();

  @override
  bool get isBusy => true;
}

class VoiceAgeProcessing extends VoiceAgeState {
  const VoiceAgeProcessing();

  @override
  bool get isBusy => true;
}

class VoiceAgeErrorState extends VoiceAgeState {
  const VoiceAgeErrorState(this.failure);

  final VoiceAgeFailure failure;
}
