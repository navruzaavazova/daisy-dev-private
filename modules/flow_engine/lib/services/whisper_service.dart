import 'package:ai_assistant/ai_assistant.dart';

abstract class WhisperService {
  Future<String> transcribe(String audioPath);
}

class OpenAiWhisperService implements WhisperService {
  const OpenAiWhisperService(this._service);

  final OpenAiSpeechService _service;

  @override
  Future<String> transcribe(String audioPath) => _service.transcribe(audioPath);
}

class MockWhisperService implements WhisperService {
  const MockWhisperService();

  @override
  Future<String> transcribe(String audioPath) async {
    await Future<void>.delayed(const Duration(seconds: 2));
    return 'I want to meet Amanda at coffeeshop in Dubai at 6pm tomorrow';
  }
}
