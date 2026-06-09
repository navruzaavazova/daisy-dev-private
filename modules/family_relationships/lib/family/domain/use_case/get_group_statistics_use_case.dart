import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/group_statistics.dart';
import 'package:family_relationships/family/domain/repository/groups_repository.dart';

class GetGroupStatisticsUseCase extends UseCase<GroupStatistics, int> {
  const GetGroupStatisticsUseCase({required GroupsRepository repository})
      : _repository = repository;

  final GroupsRepository _repository;

  @override
  FutureOr<GroupStatistics> makeRequest(int groupId) {
    return _repository.getGroupStatistics(groupId);
  }
}
