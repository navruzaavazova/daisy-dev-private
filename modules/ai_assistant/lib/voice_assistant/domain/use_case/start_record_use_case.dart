import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class StartRecordUseCase extends UseCase<String?, NoParams> {
  const StartRecordUseCase({
    required VoiceCrudRepository repository,
  }) : _repository = repository;
  final VoiceCrudRepository _repository;
  @override
  Future<String?> makeRequest(NoParams params) {
    return _repository.start();
  }
}
