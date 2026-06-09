import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/relationship_group.dart';
import 'package:family_relationships/family/domain/repository/groups_repository.dart';

class GetGroupsUseCase extends UseCase<List<RelationshipGroup>, NoParams> {
  const GetGroupsUseCase({required GroupsRepository repository})
      : _repository = repository;

  final GroupsRepository _repository;

  @override
  FutureOr<List<RelationshipGroup>> makeRequest(NoParams params) {
    return _repository.getGroups();
  }
}
