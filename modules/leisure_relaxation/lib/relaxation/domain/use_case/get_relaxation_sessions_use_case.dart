import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class GetRelaxationSessionsUseCase extends UseCase<RelaxationSessionsListModel, RelaxationSessionsQueryModel> {
  const GetRelaxationSessionsUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<RelaxationSessionsListModel> makeRequest(
    RelaxationSessionsQueryModel params,
  ) {
    return _repository.getSessions(params);
  }
}
