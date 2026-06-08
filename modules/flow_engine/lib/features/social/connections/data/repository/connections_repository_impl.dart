import 'package:flow_engine/features/social/connections/data/data_source/connections_remote_data_source.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_query_dto.dart';
import 'package:flow_engine/features/social/connections/data/mappers/connection_mapper.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/group_members_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/repository/connections_repository.dart';

class ConnectionsRepositoryImpl implements ConnectionsRepository {
  const ConnectionsRepositoryImpl({
    required ConnectionsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ConnectionsRemoteDataSource _remoteDataSource;

  @override
  Future<ConnectionsListModel> getConnections(
    ConnectionsQueryModel query,
  ) async {
    final response = await _remoteDataSource.getConnections(
      ConnectionsQueryDto(
        ordering: query.ordering,
        page: query.page,
        pageSize: query.pageSize,
        personName: query.personName,
        search: query.search,
        type: query.type,
      ),
    );

    final data = response.data;
    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<ConnectionsListModel> getGroupMembers(
    GroupMembersQueryModel query,
  ) async {
    final response = await _remoteDataSource.getGroupMembers(
      groupId: query.groupId,
      page: query.page,
      pageSize: query.pageSize,
    );
    return response.model;
  }
}
