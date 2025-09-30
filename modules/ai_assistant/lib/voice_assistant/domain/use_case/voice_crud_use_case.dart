import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class VoiceCrudUseCase extends UseCase<AiCrudModel, AudioPathUseCaseParams> {
  const VoiceCrudUseCase({
    required VoiceCrudRepository repository,
  }) : _repository = repository;
  final VoiceCrudRepository _repository;
  @override
  Future<AiCrudModel> makeRequest(AudioPathUseCaseParams params) {
    return _repository.sendVoice(params);
  }
}
