import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/get_group_members_params.dart';
import 'package:family_relationships/family/domain/use_case/get_group_members_use_case.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:network/network.dart';

/// Loads (and paginates) the members of a single relationship group for the
/// Category Detail screen.
class GroupMembersBloc extends BaseBloc<GroupMembersEvent, GroupMembersState> {
  GroupMembersBloc({required GetGroupMembersUseCase getGroupMembersUseCase})
      : _getGroupMembersUseCase = getGroupMembersUseCase,
        super(const GroupMembersState()) {
    on<FetchGroupMembersEvent>(_onFetch);
    on<LoadMoreGroupMembersEvent>(_onLoadMore);
  }

  final GetGroupMembersUseCase _getGroupMembersUseCase;

  static const _pageSize = 20;

  Future<void> _onFetch(
    FetchGroupMembersEvent event,
    Emitter<GroupMembersState> emit,
  ) async {
    emit(state.copyWith(
      status: Statuses.loading,
      groupId: event.groupId,
      error: null,
    ));

    final result = await _getGroupMembersUseCase(
      GetGroupMembersParams(groupId: event.groupId, page: 1, pageSize: _pageSize),
    );

    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (page) => emit(state.copyWith(
        status: Statuses.success,
        members: page.results,
        count: page.count,
        hasNext: page.hasNext,
        page: 1,
      )),
    );
  }

  Future<void> _onLoadMore(
    LoadMoreGroupMembersEvent event,
    Emitter<GroupMembersState> emit,
  ) async {
    if (!state.hasNext || state.isLoadingMore || state.status.isLoading) return;

    emit(state.copyWith(isLoadingMore: true));
    final nextPage = state.page + 1;

    final result = await _getGroupMembersUseCase(
      GetGroupMembersParams(
        groupId: state.groupId,
        page: nextPage,
        pageSize: _pageSize,
      ),
    );

    result.fold(
      onFailure: (_) => emit(state.copyWith(isLoadingMore: false)),
      onSuccess: (page) => emit(state.copyWith(
        members: [...state.members, ...page.results],
        count: page.count,
        hasNext: page.hasNext,
        page: nextPage,
        isLoadingMore: false,
      )),
    );
  }
}

abstract class GroupMembersEvent {
  const GroupMembersEvent();
}

class FetchGroupMembersEvent extends GroupMembersEvent {
  const FetchGroupMembersEvent(this.groupId);

  final int groupId;
}

class LoadMoreGroupMembersEvent extends GroupMembersEvent {
  const LoadMoreGroupMembersEvent();
}

class GroupMembersState {
  const GroupMembersState({
    this.status = Statuses.initial,
    this.members = const [],
    this.count = 0,
    this.groupId = 0,
    this.page = 1,
    this.hasNext = false,
    this.isLoadingMore = false,
    this.error,
  });

  final Statuses status;
  final List<Person> members;
  final int count;
  final int groupId;
  final int page;
  final bool hasNext;
  final bool isLoadingMore;
  final Failure? error;

  bool get isLoading => status.isLoading || status == Statuses.initial;
  bool get isEmpty => status.isSuccess && members.isEmpty;

  GroupMembersState copyWith({
    Statuses? status,
    List<Person>? members,
    int? count,
    int? groupId,
    int? page,
    bool? hasNext,
    bool? isLoadingMore,
    Failure? error,
  }) {
    return GroupMembersState(
      status: status ?? this.status,
      members: members ?? this.members,
      count: count ?? this.count,
      groupId: groupId ?? this.groupId,
      page: page ?? this.page,
      hasNext: hasNext ?? this.hasNext,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
    );
  }
}
