import 'dart:async';
import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'summary_stats_event.dart';
part 'summary_stats_state.dart';
part 'summary_stats_bloc.freezed.dart';

class SummaryStatsBloc extends BaseBloc<SummaryStatsEvent, SummaryStatsState> {
  SummaryStatsBloc({
    required SummaryStatsUseCase summaryStatsUseCase,
  })  : _summaryStatsUseCase = summaryStatsUseCase,
        super(SummaryStatsState()) {
    on<SetSummaryStatsEvent>(_getSummaryStats);
  }

  final SummaryStatsUseCase _summaryStatsUseCase;

  Future<void> _getSummaryStats(
      SetSummaryStatsEvent event, Emitter<SummaryStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _summaryStatsUseCase(
      StatsQueryUseCaseParams(
        startTime: event.startTime,
        endTime: event.endTime,
        categoryId: event.categoryId,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          summaryStats: s,
        ),
      ),
    );
  }
}
