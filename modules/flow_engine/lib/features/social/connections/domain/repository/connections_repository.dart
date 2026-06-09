import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/group_members_query_model.dart';

abstract interface class ConnectionsRepository {
  Future<ConnectionsListModel> getConnections(ConnectionsQueryModel query);

  /// Members of a specific relationship group.
  Future<ConnectionsListModel> getGroupMembers(GroupMembersQueryModel query);
}
