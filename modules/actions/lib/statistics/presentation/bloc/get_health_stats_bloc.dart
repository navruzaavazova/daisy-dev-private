import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_health_stats_event.dart';
part 'get_health_stats_state.dart';
part 'get_health_stats_bloc.freezed.dart';

class GetHealthStatsBloc
    extends BaseBloc<GetHealthStatsEvent, GetHealthStatsState> {
  GetHealthStatsBloc({
    required HealthStatsUseCase healthStatsUseCase,
  })  : _healthStatsUseCase = healthStatsUseCase,
        super(GetHealthStatsState()) {
    on<SetGetHealthStatsEvent>(_getHealthStats);
  }

  final HealthStatsUseCase _healthStatsUseCase;

  Future<void> _getHealthStats(
      SetGetHealthStatsEvent event, Emitter<GetHealthStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _healthStatsUseCase(
      StatsQueryUseCaseParams(
        startTime: event.startTime,
        endTime: event.endTime,
        categoryId: event.categoryId,
        source: event.source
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
          healthStats: s,
        ),
      ),
    );
  }
}
