import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/connections/domain/models/connection_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/group_members_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/use_case/get_connections_use_case.dart';
import 'package:flow_engine/features/social/connections/domain/use_case/get_group_members_use_case.dart';
import 'package:network/network.dart';

part 'connections_state.dart';

/// Drives the contact picker list: first-page load + append-on-scroll
/// pagination. When [groupId] is set the rows are a group's members
/// (`/groups/{id}/members/`); otherwise they're connections filtered by [type].
class ConnectionsCubit extends Cubit<ConnectionsState> {
  ConnectionsCubit({
    required GetConnectionsUseCase getConnections,
    this.getGroupMembers,
    this.groupId,
    this.type,
    this.pageSize = 20,
  })  : _getConnections = getConnections,
        super(const ConnectionsState());

  final GetConnectionsUseCase _getConnections;

  /// When non-null (with [groupId]), rows come from this group's members.
  final GetGroupMembersUseCase? getGroupMembers;
  final int? groupId;

  /// Backend `type` filter (e.g. "family"); null fetches all connections.
  final String? type;
  final int pageSize;

  /// Picks the right source: a group's members when [groupId] is set, else the
  /// type-filtered connections list. Both yield the same `ConnectionsListModel`.
  Future<Result<Failure, ConnectionsListModel>> _fetch(int page) async {
    final gid = groupId;
    final members = getGroupMembers;
    if (gid != null && members != null) {
      return members(
        GroupMembersQueryModel(groupId: gid, page: page, pageSize: pageSize),
      );
    }
    return _getConnections(_query(page));
  }

  /// Loads page 1, replacing any existing list. Safe to call repeatedly
  /// (e.g. retry).
  Future<void> load() async {
    emit(state.copyWith(status: Statuses.loading, page: 1));
    final result = await _fetch(1);
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(status: Statuses.error, error: f),
      ),
      onSuccess: (list) => emit(
        state.copyWith(
          status: Statuses.success,
          connections: list.results,
          page: 1,
          hasNext: list.hasNext,
        ),
      ),
    );
  }

  /// Fetches the next page and appends it. No-ops when there's nothing more
  /// to load or a load is already running.
  Future<void> loadMore() async {
    if (!state.hasNext || state.isLoadingMore) return;
    if (state.status == Statuses.loading) return;

    final nextPage = state.page + 1;
    emit(state.copyWith(isLoadingMore: true));
    final result = await _fetch(nextPage);
    result.fold(
      onFailure: (f) => emit(
        // Keep the list visible; surface the error without dropping rows.
        state.copyWith(isLoadingMore: false, status: Statuses.error, error: f),
      ),
      onSuccess: (list) => emit(
        state.copyWith(
          status: Statuses.success,
          connections: [...state.connections, ...list.results],
          page: nextPage,
          hasNext: list.hasNext,
          isLoadingMore: false,
        ),
      ),
    );
  }

  ConnectionsQueryModel _query(int page) => ConnectionsQueryModel(
        page: page,
        pageSize: pageSize,
        type: type,
      );
}
