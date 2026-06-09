import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';

abstract interface class MeetUpRepository {
  /// Creates or (when [PlanMeetUpParams.eventId] is set) updates a meet-up.
  /// Returns the created event id on create, or null on update.
  Future<int?> submitMeetUp(PlanMeetUpParams params);
}
