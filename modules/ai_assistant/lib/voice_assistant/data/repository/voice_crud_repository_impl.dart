import 'package:ai_assistant/ai_assistant.dart';

class VoiceCrudRepositoryImpl implements VoiceCrudRepository {
  VoiceCrudRepositoryImpl(
      {required VoiceAssistantRemoteDataSource remoteDataSource,
      required VoiceAssistantLocalDataSource localDataSource,
      required OpenAiSpeechService openAiSpeechService})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _openAiSpeechService = openAiSpeechService;

  final VoiceAssistantRemoteDataSource _remoteDataSource;
  final VoiceAssistantLocalDataSource _localDataSource;
  final OpenAiSpeechService _openAiSpeechService;

  @override
  Future<String> sendVoice(AudioPathUseCaseParams audioPath) async {
    final result = await _openAiSpeechService.transcribe(audioPath.path);
    return result;
  }

  @override
  Stream<double> getAmplitudeStream() => _localDataSource.getAmplitudeStream();

  @override
  Future<String?> start() => _localDataSource.startRecord();

  @override
  Future<void> stop() => _localDataSource.stopRecord();

  @override
  Future<AiCrudModel> sendText(TextCrudUseCaseParams params) async {
    final result = await _remoteDataSource.sendText(
      TextCrudRequestDto(
        text: params.text,
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
