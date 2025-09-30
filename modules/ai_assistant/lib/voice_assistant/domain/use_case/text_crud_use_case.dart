import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class TextCrudUseCase extends UseCase<AiCrudModel, TextCrudUseCaseParams> {
  const TextCrudUseCase({
    required VoiceCrudRepository repository,
  }) : _repository = repository;
  final VoiceCrudRepository _repository;
  @override
  Future<AiCrudModel> makeRequest(TextCrudUseCaseParams params) {
    return _repository.sendText(
      params,
    );
  }
}
