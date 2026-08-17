import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/repository/meetup_summary_repository.dart';

class GetMeetupSummaryUseCase extends UseCase<MeetupSummary, DateTime> {
  const GetMeetupSummaryUseCase({required MeetupSummaryRepository repository})
      : _repository = repository;

  final MeetupSummaryRepository _repository;

  @override
  FutureOr<MeetupSummary> makeRequest(DateTime now) =>
      _repository.getSummary(now);
}
