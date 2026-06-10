import 'dart:async';

import 'package:auth/sign_up/data/services/services.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/foundation.dart';

part 'voice_age_state.dart';

/// Owns the mic-to-age lifecycle on [OnboardingVoiceScreen]: record → stop →
/// transcribe → extract integer. A single tap toggles between recording and
/// stop-and-process, so the screen doesn't juggle booleans.
///
/// The recognized age is pushed onto [ages] (fire-once) rather than baked into
/// state — the screen writes it into its `TextEditingController`, which already
/// drives the "next" button. State only reflects the current phase for the UI.
class VoiceAgeCubit extends Cubit<VoiceAgeState> {
  VoiceAgeCubit({
    required AgeAudioRecorder recorder,
    required AgeVoiceService voice,
  })  : _recorder = recorder,
        _voice = voice,
        super(const VoiceAgeIdle());

  final AgeAudioRecorder _recorder;
  final AgeVoiceService _voice;

  // Where the recording is being written while in VoiceAgeRecording.
  String? _recordingPath;

  final StreamController<int> _ages = StreamController<int>.broadcast();

  /// Fire-once stream of recognized ages. The screen subscribes and fills the
  /// age field.
  Stream<int> get ages => _ages.stream;

  /// Single entry point for the mic button: starts recording when idle,
  /// otherwise stops and runs transcription + extraction.
  Future<void> tapMic() async {
    switch (state) {
      case VoiceAgeIdle():
      case VoiceAgeErrorState():
        await _start();
      case VoiceAgeRecording():
        await _stopAndProcess();
      case VoiceAgeProcessing():
        // Busy — ignore extra taps.
        break;
    }
  }

  Future<void> _start() async {
    final path = await _recorder.startRecording();
    if (path == null) {
      emit(const VoiceAgeErrorState(VoiceAgeFailure.permissionDenied));
      return;
    }
    _recordingPath = path;
    emit(const VoiceAgeRecording());
  }

  Future<void> _stopAndProcess() async {
    final path = _recordingPath;
    _recordingPath = null;
    emit(const VoiceAgeProcessing());
    await _recorder.stopRecording();

    if (path == null) {
      emit(const VoiceAgeErrorState(VoiceAgeFailure.notRecognized));
      return;
    }

    final int? age;
    try {
      final transcript = await _voice.transcribe(path);
      debugPrint('[VoiceAge] transcript: "$transcript"');
      age = await _voice.extractAge(transcript);
      debugPrint('[VoiceAge] extracted age: $age');
    } on Exception catch (e, st) {
      debugPrint('[VoiceAge] transcription/extraction failed: $e\n$st');
      emit(const VoiceAgeErrorState(VoiceAgeFailure.transcriptionFailed));
      return;
    }

    if (age == null) {
      emit(const VoiceAgeErrorState(VoiceAgeFailure.notRecognized));
      return;
    }

    _ages.add(age);
    emit(const VoiceAgeIdle());
  }

  @override
  Future<void> close() {
    _ages.close();
    _recorder.dispose();
    return super.close();
  }
}
