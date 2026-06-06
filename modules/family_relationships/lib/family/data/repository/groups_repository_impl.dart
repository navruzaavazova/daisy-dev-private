import 'package:family_relationships/family/data/data_source/groups_remote_data_source.dart';
import 'package:family_relationships/family/data/dto/response/group_dto.dart';
import 'package:family_relationships/family/domain/models/get_group_members_params.dart';
import 'package:family_relationships/family/domain/models/group_statistics.dart';
import 'package:family_relationships/family/domain/models/relationship_group.dart';
import 'package:family_relationships/people/data/dto/response/person_dto.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';
import 'package:family_relationships/people/domain/model/person.dart';

import 'package:family_relationships/family/domain/repository/groups_repository.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  const GroupsRepositoryImpl({required GroupsRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final GroupsRemoteDataSource _remoteDataSource;

  @override
  Future<List<RelationshipGroup>> getGroups() async {
    // The grid shows a handful of groups; one generous page is plenty.
    final response = await _remoteDataSource.getGroups(pageSize: 50);
    return response.results.map(_toGroup).toList();
  }

  @override
  Future<PeoplePage> getGroupMembers(GetGroupMembersParams params) async {
    final response = await _remoteDataSource.getGroupMembers(
      groupId: params.groupId,
      page: params.page,
      pageSize: params.pageSize,
    );

    return PeoplePage(
      count: response.count,
      hasNext: response.next != null && response.next!.isNotEmpty,
      results: response.results.map(_toPerson).toList(),
    );
  }

  @override
  Future<GroupStatistics> getGroupStatistics(int groupId) async {
    final response = await _remoteDataSource.getGroupStatistics(groupId);
    final dto = response.data;
    if (dto == null) {
      return const GroupStatistics(
        memberCount: 0,
        interactionScore: 0,
        weeklyTargetInteractions: 0,
        actualWeeklyInteractions: 0,
        lastContactedAt: null,
      );
    }
    return GroupStatistics(
      memberCount: dto.memberCount,
      interactionScore: dto.interactionScore,
      weeklyTargetInteractions: dto.weeklyTargetInteractions,
      actualWeeklyInteractions: dto.actualWeeklyInteractions,
      lastContactedAt: dto.lastContactedAt,
    );
  }

  RelationshipGroup _toGroup(GroupDto dto) => RelationshipGroup(
        id: dto.id,
        name: dto.name,
        memberCount: dto.memberCount,
        weeklyTargetInteractions: dto.weeklyTargetInteractions,
      );

  Person _toPerson(PersonDto dto) => Person(
        id: dto.id,
        displayName: dto.name,
        email: dto.email,
        phone: dto.phone,
        avatarUrl: dto.avatar,
        source: dto.source,
        metrics: dto.metrics,
      );
}
