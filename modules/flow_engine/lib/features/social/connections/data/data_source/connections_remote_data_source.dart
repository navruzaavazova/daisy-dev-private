import 'package:common_base/endpoints.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_list_response.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_query_dto.dart';
import 'package:flow_engine/features/social/connections/data/dto/members_list_response.dart';
import 'package:network/network.dart';

class ConnectionsRemoteDataSource {
  const ConnectionsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<ConnectionsListResponse> getConnections(
    ConnectionsQueryDto query,
  ) async {
    return _apiService.get(
      Endpoints.connectionsList,
      params: query.toJson(),
      parser: ObjectParser(ConnectionsListResponse.fromJson),
    );
  }

  /// `GET /relationships/groups/{id}/members/` — paginated members of a group.
  Future<MembersListResponse> getGroupMembers({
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
      parser: ObjectParser(MembersListResponse.fromJson),
    );
  }
}
