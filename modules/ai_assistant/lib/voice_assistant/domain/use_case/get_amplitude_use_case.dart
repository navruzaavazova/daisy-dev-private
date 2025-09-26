import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';

class GetAmplitudeUseCase {
  const GetAmplitudeUseCase({
    required VoiceCrudRepository repository,
  }) : _repository = repository;

  final VoiceCrudRepository _repository;
  
  Stream<double> makeRequest(NoParams params) {
    return _repository.getAmplitudeStream();
  }
}
