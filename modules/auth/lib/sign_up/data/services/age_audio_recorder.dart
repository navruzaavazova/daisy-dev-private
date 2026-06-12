import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Minimal microphone recorder for the onboarding age screen.
///
/// Intentionally self-contained inside `auth` (no dependency on `ai_assistant`
/// / `flow_engine`). Mirrors the recording half of the assistant's
/// `AudioRecordService` but drops the amplitude stream — the age screen only
/// needs a single short clip to send to Whisper.
class AgeAudioRecorder {
  final _record = AudioRecorder();

  /// Starts recording and returns the destination file path, or `null` if the
  /// microphone permission was denied.
  Future<String?> startRecording() async {
    if (!await _record.hasPermission()) return null;

    final path = await _generateFilePath();
    await _record.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: path,
    );
    return path;
  }

  Future<void> stopRecording() async {
    await _record.stop();
  }

  Future<void> dispose() async {
    await _record.dispose();
  }

  Future<String> _generateFilePath() async {
    final dir = await getTemporaryDirectory();
    final fileName = 'age_voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    return '${dir.path}/$fileName';
  }
}
