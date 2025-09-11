import 'package:actions/actions.dart';

abstract interface class ActivitiesRepository {
  Future<ActivityListModel> getActivities();
  Future<ActivityResponseModel> createActivity(ActivityUseCaseParams params);
  Future<ActivityResponseModel> edit({
    required PatchActivityUseCaseParams params,
    required ActivityId id,
  });
  Future<ActivityResponseModel> put({
    required PatchActivityUseCaseParams params,
    required ActivityId id,
  });
  Future<ActivityResponseModel> delete({
    required ActivityId id,
  });
  Future<ActivityResponseModel> info({
    required ActivityId id,
  });

}
