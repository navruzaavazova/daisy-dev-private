import 'dart:math';

import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioRecordService {
  final _record = AudioRecorder();

  Future<String?> startRecording() async {
    if (await _record.hasPermission()) {
      final path = await _generateFilePath();
      await _record.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
          ),
          path: path);
      return path;
    }
    return null;
  }

  Future<String> _generateFilePath() async {
    final dir = await getTemporaryDirectory();
    final fileName = "voice_${DateTime.now().millisecondsSinceEpoch}.m4a";
    return "${dir.path}/$fileName";
  }

  Future<void> stopRecording() async {
    await _record.stop();
  }

  Stream<double> amplitudeStream({
    Duration interval = const Duration(milliseconds: 80),
  }) {
    double last = 0; // для EMA
    const alpha = 0.35; // сглаживание 0..1

    return _record.onAmplitudeChanged(interval).map((amp) {
      // amp.current в dBFS, как правило диапазон [-160..0]
      final db = amp.current;
      final linear = db <= -160 ? 0.0 : pow(10, db / 20.0).toDouble();
      // экспоненциальное сглаживание
      final smoothed = alpha * linear + (1 - alpha) * last;
      last = smoothed;
      return smoothed.clamp(0.0, 1.0);
    });
  }
}
