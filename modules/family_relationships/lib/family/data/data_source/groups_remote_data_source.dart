import 'package:common_base/endpoints.dart';
import 'package:family_relationships/family/data/dto/response/group_statistics_response.dart';
import 'package:family_relationships/family/data/dto/response/groups_list_response.dart';
import 'package:family_relationships/people/data/dto/response/people_list_response.dart';
import 'package:network/network.dart';

class GroupsRemoteDataSource {
  const GroupsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  /// `GET /relationships/groups/{id}/members/` — paginated members of a group.
  ///
  /// Members share the people shape (+ a `metrics` map), so the people list
  /// response/DTO are reused for parsing.
  Future<PeopleListResponse> getGroupMembers({
    required int groupId,
    int? page,
    int? pageSize,
  }) async {
    final params = <String, dynamic>{
      if (page != null) 'page': page,
      if (pageSize != null) 'page_size': pageSize,
    };

    return _apiService.get(
      '${Endpoints.groups}$groupId/members/',
      params: params,
      parser: ObjectParser(PeopleListResponse.fromJson),
    );
  }

  /// `GET /relationships/groups/{id}/statistics/` — group-level aggregates.
  Future<GroupStatisticsResponse> getGroupStatistics(int groupId) async {
    return _apiService.get(
      '${Endpoints.groups}$groupId/statistics/',
      parser: ObjectParser(GroupStatisticsResponse.fromJson),
    );
  }

  /// `GET /relationships/groups/` — the user's relationship groups.
  Future<GroupsListResponse> getGroups({
    String? ordering,
    int? page,
    int? pageSize,
  }) async {
    final params = <String, dynamic>{
      if (ordering != null && ordering.isNotEmpty) 'ordering': ordering,
      if (page != null) 'page': page,
      if (pageSize != null) 'page_size': pageSize,
    };

    return _apiService.get(
      Endpoints.groups,
      params: params,
      parser: ObjectParser(GroupsListResponse.fromJson),
    );
  }
}
