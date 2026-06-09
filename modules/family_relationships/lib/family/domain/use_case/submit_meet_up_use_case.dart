import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:family_relationships/family/domain/repository/meet_up_repository.dart';

class SubmitMeetUpUseCase extends UseCase<int?, PlanMeetUpParams> {
  const SubmitMeetUpUseCase({required MeetUpRepository repository})
      : _repository = repository;

  final MeetUpRepository _repository;

  @override
  FutureOr<int?> makeRequest(PlanMeetUpParams params) {
    return _repository.submitMeetUp(params);
  }
}
