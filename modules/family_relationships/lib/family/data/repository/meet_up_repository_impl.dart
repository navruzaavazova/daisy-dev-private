import 'package:family_relationships/family/data/data_source/meet_up_remote_data_source.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:family_relationships/family/domain/repository/meet_up_repository.dart';

class MeetUpRepositoryImpl implements MeetUpRepository {
  const MeetUpRepositoryImpl({required MeetUpRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final MeetUpRemoteDataSource _remoteDataSource;

  @override
  Future<int?> submitMeetUp(PlanMeetUpParams params) async {
    final eventId = params.eventId;
    if (eventId != null) {
      await _remoteDataSource.updateMeetUp(
        id: eventId,
        title: params.title,
        description: params.description,
        startTime: params.startTime,
        endTime: params.endTime,
        relatedPeople: params.relatedPeople,
      );
      return null;
    }
    return _remoteDataSource.createMeetUp(
      title: params.title,
      description: params.description,
      startTime: params.startTime,
      endTime: params.endTime,
      relatedPeople: params.relatedPeople,
    );
  }
}
