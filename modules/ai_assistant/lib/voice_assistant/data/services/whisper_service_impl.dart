import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';

class OpenAiWhisperService implements WhisperService {
  const OpenAiWhisperService(this._service);

  final OpenAiSpeechService _service;

  @override
  Future<String> transcribe(String audioPath) => _service.transcribe(audioPath);
}
