import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class DeleteRelaxationGoalUseCase extends UseCase<void, int> {
  const DeleteRelaxationGoalUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<void> makeRequest(int params) => _repository.deleteGoal(params);
}
