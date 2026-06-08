import 'package:common_base/endpoints.dart';
import 'package:flow_engine/features/social/groups/data/groups_list_response.dart';
import 'package:network/network.dart';

class GroupsRemoteDataSource {
  const GroupsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  /// `GET /relationships/groups/` — the user's relationship groups.
  Future<GroupsListResponse> getGroups() async {
    return _apiService.get(
      Endpoints.groups,
      parser: ObjectParser(GroupsListResponse.fromJson),
    );
  }
}
