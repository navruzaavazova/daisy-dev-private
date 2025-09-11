import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class PutActivityUseCase
    extends UseCase<ActivityResponseModel, PatchActivityUseCaseParams> {
  const PutActivityUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<ActivityResponseModel> makeRequest(PatchActivityUseCaseParams params) {
    return _repository.put(
      params: params,
      id: params.activityId,
    );
  }
}
