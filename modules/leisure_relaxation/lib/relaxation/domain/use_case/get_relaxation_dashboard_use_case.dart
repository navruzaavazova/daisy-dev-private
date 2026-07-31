import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class GetRelaxationDashboardUseCase extends UseCase<RelaxationDashboardModel, RelaxationDashboardQueryModel> {
  const GetRelaxationDashboardUseCase({
    required RelaxationRepository repository,
  }) : _repository = repository;

  final RelaxationRepository _repository;

  @override
  Future<RelaxationDashboardModel> makeRequest(
    RelaxationDashboardQueryModel params,
  ) {
    return _repository.getDashboard(params);
  }
}
