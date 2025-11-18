import 'dart:async';

import 'package:ai_assistant/ai_assistant.dart';

class VoiceAssistantLocalDataSource {

  const VoiceAssistantLocalDataSource({
    required AudioRecordService audioRecordService,
  }) : _audioRecordService = audioRecordService;
  final AudioRecordService _audioRecordService;


  /// Start recording
  Future<String?> startRecord() async {
    final path = await _audioRecordService.startRecording();
    return path;
  }

  Future<void> stopRecord() async {
    await _audioRecordService.stopRecording();
  }

  /// Amplitude stream from 0.0 to 1.0 for wave form
  Stream<double> getAmplitudeStream() {
    return _audioRecordService.amplitudeStream();
  }

  
}
