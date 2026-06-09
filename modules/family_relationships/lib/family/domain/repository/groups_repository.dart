import 'package:family_relationships/family/domain/models/get_group_members_params.dart';
import 'package:family_relationships/family/domain/models/group_statistics.dart';
import 'package:family_relationships/family/domain/models/relationship_group.dart';
import 'package:family_relationships/people/domain/model/people_page.dart';

abstract interface class GroupsRepository {
  /// Fetches the user's relationship groups (a handful — fetched as one page).
  Future<List<RelationshipGroup>> getGroups();

  /// Fetches a page of a group's members (people shape + metrics).
  Future<PeoplePage> getGroupMembers(GetGroupMembersParams params);

  /// Fetches group-level aggregates for the Category Detail header.
  Future<GroupStatistics> getGroupStatistics(int groupId);
}
