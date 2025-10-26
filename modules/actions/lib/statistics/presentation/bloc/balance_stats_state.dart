part of 'balance_stats_bloc.dart';

@freezed
abstract class BalanceStatsState with _$BalanceStatsState {
  const factory BalanceStatsState({
    @Default(Statuses.initial) final Statuses status,
    final List<BalanceStatsResponseModel>? balanceStats,
    final Failure? error,
  }) = _BalanceStatsState;
  const BalanceStatsState._();
}
