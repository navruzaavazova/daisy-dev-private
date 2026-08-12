import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';

/// Transcription via the backend AI **bridge** (`/ai/transcribe`) instead of a
/// direct OpenAI call. Drop-in replacement for `OpenAiWhisperService`: same
/// `WhisperService` interface, the audio file is uploaded to the backend which
/// runs Whisper server-side and returns the text. See
/// docs/ai-backend-migration-guide.md (seam 2).
class BackendWhisperService implements WhisperService {
  const BackendWhisperService(this._bridge);

  final AiBridgeService _bridge;

  @override
  Future<String> transcribe(String audioPath) => _bridge.transcribe(audioPath);
}
