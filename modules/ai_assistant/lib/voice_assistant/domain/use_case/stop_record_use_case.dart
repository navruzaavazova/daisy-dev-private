import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class StopRecordUseCase extends UseCase<void, NoParams> {
  const StopRecordUseCase({
    required VoiceCrudRepository repository,
  }) : _repository = repository;
  final VoiceCrudRepository _repository;
  @override
  Future<void> makeRequest(NoParams params) {
    return _repository.stop();
  }
}
