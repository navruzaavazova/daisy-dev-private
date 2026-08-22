import 'dart:async';

import 'package:ai_assistant/voice_assistant/data/services/audio_record_service.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network.dart';

/// Single, friendly copy for every "we couldn't understand the voice" outcome —
/// non-speech (a pet, noise), an empty/too-short recording, a transcription or
/// intent-classification failure. Shown as a gentle nudge, never a raw error.
const unheardMessage = "Didn't catch that — try again.";

// Owns the listening shell's input lifecycle (recording, transcribing, text
// mode) so the screen no longer juggles four booleans (`_isHeld`,
// `_isRecording`, `_isTranscribing`, `_isTextMode`). Everything reachable
// from the petal-spinning sequence is encoded here as a sealed state, which
// makes invalid combinations (e.g. recording + typing simultaneously)
// unrepresentable.
//
// The cubit doesn't know about the flow engine. When a transcript is ready
// it pushes onto `transcripts` — the screen subscribes and decides whether
// to route through `IntentExtractor` (listening shell) or
// `VoiceStepProcessor` (active flow).

sealed class ListeningState {
  const ListeningState();

  // Drives the petal AnimationController. Single source of truth replaces
  // the five scattered start/stop callsites.
  bool get petalShouldSpin => false;

  // Mic button visual: white normally, green while held.
  bool get isHeld => false;

  // Keyboard button visual + TextField visibility on the listening shell.
  bool get isTextMode => false;

  // Centre label shown in the bottom bar (e.g. "Listening…"). Empty = no label.
  String get statusLabel => '';
}

class ListeningIdle extends ListeningState {
  const ListeningIdle();
}

class ListeningRecording extends ListeningState {
  const ListeningRecording(this.recordingPath);

  final String recordingPath;

  @override
  bool get petalShouldSpin => true;

  @override
  bool get isHeld => true;

  @override
  String get statusLabel => 'Listening…';
}

class ListeningTranscribing extends ListeningState {
  const ListeningTranscribing();

  @override
  bool get petalShouldSpin => true;

  @override
  String get statusLabel => 'Transcribing…';
}

class ListeningTextIdle extends ListeningState {
  const ListeningTextIdle();

  @override
  bool get isTextMode => true;
}

class ListeningTextSubmitting extends ListeningState {
  const ListeningTextSubmitting();

  @override
  bool get petalShouldSpin => true;

  @override
  String get statusLabel => 'Sending…';
}

class ListeningError extends ListeningState {
  const ListeningError(this.message);

  final String message;
}

/// Бэк отказал по лимиту (429). Отдельное состояние, а не [ListeningError]:
/// это не сбой распознавания, и экран реагирует на него предложением
/// подписки, а не подсказкой «повтори».
class ListeningLimitReached extends ListeningState {
  const ListeningLimitReached(this.failure);

  final RateLimitFailure failure;
}

class ListeningCubit extends Cubit<ListeningState> {
  ListeningCubit({
    required AudioRecordService audio,
    required WhisperService whisper,
  })  : _audio = audio,
        _whisper = whisper,
        super(const ListeningIdle());

  final AudioRecordService _audio;
  final WhisperService _whisper;

  // One-shot signal: a non-empty transcript ready for routing. Separate from
  // state because state describes what's happening *now*, while the screen
  // needs a fire-once event to navigate. Broadcast so the screen can attach
  // / detach safely across rebuilds.
  final StreamController<String> _transcripts = StreamController<String>.broadcast();
  Stream<String> get transcripts => _transcripts.stream;

  // ── Voice ───────────────────────────────────────────────────────────────

  Future<void> pressDown() async {
    if (state is! ListeningIdle && state is! ListeningTextIdle) return;
    final path = await _audio.startRecording();
    if (path == null) {
      emit(const ListeningError(
        'Microphone access is off. Enable it in Settings to talk to Daisy.',
      ));
      emit(const ListeningIdle());
      return;
    }
    emit(ListeningRecording(path));
  }

  Future<void> pressUp() async {
    final s = state;
    if (s is! ListeningRecording) return;
    emit(const ListeningTranscribing());
    await _audio.stopRecording();
    final String transcript;
    try {
      transcript = await _whisper.transcribe(s.recordingPath);
    } on RateLimitFailure catch (e) {
      // Лимит исчерпан — «не расслышала» тут было бы враньём: юзер повторит
      // запись и упрётся в тот же отказ.
      emit(ListeningLimitReached(e));
      emit(const ListeningIdle());
      return;
    } catch (e) {
      // Non-speech (a pet, background noise), audio too short, or a network
      // hiccup all land here. To the user that's "we didn't get usable
      // speech" — a gentle nudge, never a raw exception. Keep the detail in
      // the logs for debugging.
      //
      // Ловим всё, а не `on Exception`: сетевые сбои приходят типом [Failure],
      // который наследует Equatable, а не Exception, и мимо `on Exception`
      // улетал в незакрытый future — юзер оставался с крутящимся лепестком.
      debugPrint('[voice] transcription failed: $e');
      emit(const ListeningError(unheardMessage));
      emit(const ListeningIdle());
      return;
    }
    final cleaned = transcript.trim();
    if (cleaned.isEmpty) {
      // Whisper heard no words (e.g. a meow, a cough) — same gentle nudge
      // instead of silently doing nothing.
      emit(const ListeningError(unheardMessage));
      emit(const ListeningIdle());
      return;
    }
    _transcripts.add(cleaned);
    emit(const ListeningIdle());
  }

  Future<void> pressCancel() async {
    final s = state;
    if (s is ListeningRecording) {
      await _audio.stopRecording();
      emit(const ListeningIdle());
    }
  }

  // ── Text ────────────────────────────────────────────────────────────────

  void enterTextMode() {
    if (state is ListeningIdle) emit(const ListeningTextIdle());
  }

  void exitTextMode() {
    if (state is ListeningTextIdle) emit(const ListeningIdle());
  }

  Future<void> submitText(String text) async {
    if (state is! ListeningTextIdle) return;
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;
    emit(const ListeningTextSubmitting());
    _transcripts.add(cleaned);
    emit(const ListeningIdle());
  }

  // Called when an external owner (the screen's flow listener) wants the
  // listening UI to settle — e.g. after intent classification fails and
  // we've shown a snackbar but want to return to idle without losing focus.
  void resetToIdle() => emit(const ListeningIdle());

  @override
  Future<void> close() {
    _transcripts.close();
    return super.close();
  }
}
