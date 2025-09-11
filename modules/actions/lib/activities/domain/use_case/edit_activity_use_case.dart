import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';

class EditActivityUseCase
    extends UseCase<ActivityResponseModel, PatchActivityUseCaseParams> {
  const EditActivityUseCase({
    required ActivitiesRepository repository,
  }) : _repository = repository;
  final ActivitiesRepository _repository;
  @override
  Future<ActivityResponseModel> makeRequest(PatchActivityUseCaseParams params) {
    return _repository.edit(
      params: params,
      id: params.activityId,
    );
  }
}
