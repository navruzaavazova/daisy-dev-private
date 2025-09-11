import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class DeleteActivityUseCase extends UseCase<void, ActivityId> {
  const DeleteActivityUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<void> makeRequest(ActivityId params) {
    return _repository.delete(id: params);
  }
}
