import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/get_group_members_params.dart';
import 'package:family_relationships/family/domain/repository/groups_repository.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';

class GetGroupMembersUseCase extends UseCase<PeoplePage, GetGroupMembersParams> {
  const GetGroupMembersUseCase({required GroupsRepository repository})
      : _repository = repository;

  final GroupsRepository _repository;

  @override
  FutureOr<PeoplePage> makeRequest(GetGroupMembersParams params) {
    return _repository.getGroupMembers(params);
  }
}
