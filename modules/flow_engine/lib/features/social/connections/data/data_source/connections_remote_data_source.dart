import 'package:common_base/endpoints.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_list_response.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_query_dto.dart';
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
}
