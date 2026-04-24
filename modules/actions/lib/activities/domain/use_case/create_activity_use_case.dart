import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class CreateActivityUseCase
    extends UseCase<ActivityResponseModel, ActivityUseCaseParams> {
  const CreateActivityUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<ActivityResponseModel> makeRequest(ActivityUseCaseParams params) {
    return _repository.createActivity(params);
  }
}
