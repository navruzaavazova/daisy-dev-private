import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class ActivityInfoUseCase extends UseCase<ActivityResponseModel, ActivityId> {
  const ActivityInfoUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<ActivityResponseModel> makeRequest(ActivityId params) {
    return _repository.info(id: params);
  }
}
