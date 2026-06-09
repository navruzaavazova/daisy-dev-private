import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/relationship_group.dart';
import 'package:family_relationships/family/domain/use_case/get_groups_use_case.dart';
import 'package:network/network.dart';

/// Loads the relationship groups shown in the Family screen's grid.
class GroupsBloc extends BaseBloc<GroupsEvent, GroupsState> {
  GroupsBloc({required GetGroupsUseCase getGroupsUseCase})
      : _getGroupsUseCase = getGroupsUseCase,
        super(const GroupsState()) {
    on<FetchGroupsEvent>(_onFetch);
  }

  final GetGroupsUseCase _getGroupsUseCase;

  Future<void> _onFetch(
    FetchGroupsEvent event,
    Emitter<GroupsState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _getGroupsUseCase(NoParams());

    result.fold(
      onFailure: (f) => emit(state.copyWith(
        status: Statuses.error,
        error: f,
      )),
      onSuccess: (groups) => emit(state.copyWith(
        status: Statuses.success,
        groups: groups,
      )),
    );
  }
}

abstract class GroupsEvent {
  const GroupsEvent();
}

class FetchGroupsEvent extends GroupsEvent {
  const FetchGroupsEvent();
}

class GroupsState {
  const GroupsState({
    this.status = Statuses.initial,
    this.groups = const [],
    this.error,
  });

  final Statuses status;
  final List<RelationshipGroup> groups;
  final Failure? error;

  bool get isLoading => status.isLoading || status == Statuses.initial;
  bool get isEmpty => status.isSuccess && groups.isEmpty;

  GroupsState copyWith({
    Statuses? status,
    List<RelationshipGroup>? groups,
    Failure? error,
  }) {
    return GroupsState(
      status: status ?? this.status,
      groups: groups ?? this.groups,
      error: error,
    );
  }
}
