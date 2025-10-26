import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'balance_stats_event.dart';
part 'balance_stats_state.dart';
part 'balance_stats_bloc.freezed.dart';

class BalanceStatsBloc extends BaseBloc<BalanceStatsEvent, BalanceStatsState> {
  BalanceStatsBloc({
    required BalanceStatsUseCase balanceStatsUseCase,
  })  : _balanceStatsUseCase = balanceStatsUseCase,
        super(BalanceStatsState()) {
    on<SetBalanceStatsEvent>(_getBalanceStats);
  }
  final BalanceStatsUseCase _balanceStatsUseCase;

  Future<void> _getBalanceStats(
      SetBalanceStatsEvent event, Emitter<BalanceStatsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _balanceStatsUseCase(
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
          balanceStats: s,
        ),
      ),
    );
  }
}
