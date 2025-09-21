import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'daily_stats_event.dart';
part 'daily_stats_state.dart';
part 'daily_stats_bloc.freezed.dart';

class DailyStatsBloc extends BaseBloc<DailyStatsEvent, DailyStatsState> {
  DailyStatsBloc({
    required DailyStatsUseCase dailyStatsUseCase,
  })  : _dailyStatsUseCase = dailyStatsUseCase,
        super(DailyStatsState()) {
    on<SetDailyStatsEvent>(_getDailyStats);
  }

  final DailyStatsUseCase _dailyStatsUseCase;

  Future<void> _getDailyStats(
      SetDailyStatsEvent event, Emitter<DailyStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _dailyStatsUseCase(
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
          dailyStats: s,
        ),
      ),
    );
  }
}
