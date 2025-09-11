import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class GetActivitiesUseCase extends UseCase<ActivityListModel, NoParams>{
  const GetActivitiesUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<ActivityListModel> makeRequest(NoParams params) {
    return _repository.getActivities();
  }
}