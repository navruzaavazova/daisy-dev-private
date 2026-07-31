import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class PatchRelaxationSessionUseCase extends UseCase<RelaxationSessionModel, PatchRelaxationSessionParams> {
  const PatchRelaxationSessionUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<RelaxationSessionModel> makeRequest(
    PatchRelaxationSessionParams params,
  ) {
    return _repository.patchSession(params);
  }
}
