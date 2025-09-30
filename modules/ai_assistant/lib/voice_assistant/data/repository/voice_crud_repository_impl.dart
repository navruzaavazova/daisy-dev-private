import 'package:ai_assistant/ai_assistant.dart';

class VoiceCrudRepositoryImpl implements VoiceCrudRepository {
  VoiceCrudRepositoryImpl(
      {required VoiceAssistantRemoteDataSource remoteDataSource,
      required VoiceAssistantLocalDataSource localDataSource})
      : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final VoiceAssistantRemoteDataSource _remoteDataSource;
  final VoiceAssistantLocalDataSource _localDataSource;

  @override
  Future<AiCrudModel> sendVoice(AudioPathUseCaseParams audioPath) async {
    final result = await _remoteDataSource.sendVoice(path: audioPath.path);
    return result.toEntity();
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
    return result.toEntity();
  }
}
