import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class UpsertRelaxationGoalUseCase extends UseCase<RelaxationGoalModel, UpsertRelaxationGoalParams> {
  const UpsertRelaxationGoalUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<RelaxationGoalModel> makeRequest(UpsertRelaxationGoalParams params) {
    return _repository.upsertGoal(params);
  }
}
