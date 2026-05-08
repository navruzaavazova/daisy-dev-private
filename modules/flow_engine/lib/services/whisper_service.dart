abstract class WhisperService {
  Future<String> transcribe(String audioPath);
}

class MockWhisperService implements WhisperService {
  const MockWhisperService();

  @override
  Future<String> transcribe(String audioPath) async {
    await Future<void>.delayed(const Duration(seconds: 2));
    return 'I want to meet Amanda at coffeeshop in Dubai at 6pm tomorrow';
  }
}
