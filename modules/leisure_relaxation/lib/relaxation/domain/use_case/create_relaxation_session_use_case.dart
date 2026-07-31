import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class CreateRelaxationSessionUseCase extends UseCase<RelaxationSessionModel, CreateRelaxationSessionParams> {
  const CreateRelaxationSessionUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<RelaxationSessionModel> makeRequest(
    CreateRelaxationSessionParams params,
  ) {
    return _repository.createSession(params);
  }
}
