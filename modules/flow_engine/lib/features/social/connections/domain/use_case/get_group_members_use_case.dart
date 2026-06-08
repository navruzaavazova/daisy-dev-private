import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/group_members_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/repository/connections_repository.dart';

/// Fetches a group's members as contact-picker rows. Same return shape as
/// [GetConnectionsUseCase] so the contact list renders them unchanged.
class GetGroupMembersUseCase
    extends UseCase<ConnectionsListModel, GroupMembersQueryModel> {
  const GetGroupMembersUseCase({required ConnectionsRepository repository})
      : _repository = repository;

  final ConnectionsRepository _repository;

  @override
  Future<ConnectionsListModel> makeRequest(GroupMembersQueryModel params) {
    return _repository.getGroupMembers(params);
  }
}
