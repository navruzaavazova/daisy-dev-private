import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/group_statistics.dart';
import 'package:family_relationships/family/domain/use_case/get_group_statistics_use_case.dart';
import 'package:network/network.dart';

/// Loads group-level aggregates for the Category Detail header.
class GroupStatisticsBloc
    extends BaseBloc<GroupStatisticsEvent, GroupStatisticsState> {
  GroupStatisticsBloc({
    required GetGroupStatisticsUseCase getGroupStatisticsUseCase,
  })  : _getGroupStatisticsUseCase = getGroupStatisticsUseCase,
        super(const GroupStatisticsState()) {
    on<FetchGroupStatisticsEvent>(_onFetch);
  }

  final GetGroupStatisticsUseCase _getGroupStatisticsUseCase;

  Future<void> _onFetch(
    FetchGroupStatisticsEvent event,
    Emitter<GroupStatisticsState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _getGroupStatisticsUseCase(event.groupId);

    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (stats) => emit(state.copyWith(
        status: Statuses.success,
        stats: stats,
      )),
    );
  }
}

abstract class GroupStatisticsEvent {
  const GroupStatisticsEvent();
}

class FetchGroupStatisticsEvent extends GroupStatisticsEvent {
  const FetchGroupStatisticsEvent(this.groupId);

  final int groupId;
}

class GroupStatisticsState {
  const GroupStatisticsState({
    this.status = Statuses.initial,
    this.stats,
    this.error,
  });

  final Statuses status;
  final GroupStatistics? stats;
  final Failure? error;

  bool get isLoading => status.isLoading || status == Statuses.initial;

  GroupStatisticsState copyWith({
    Statuses? status,
    GroupStatistics? stats,
    Failure? error,
  }) {
    return GroupStatisticsState(
      status: status ?? this.status,
      stats: stats ?? this.stats,
      error: error,
    );
  }
}
