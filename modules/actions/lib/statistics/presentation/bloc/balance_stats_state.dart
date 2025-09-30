part of 'balance_stats_bloc.dart';

@freezed
abstract class BalanceStatsState with _$BalanceStatsState {
  const factory BalanceStatsState({
    @Default(Statuses.initial) Statuses status,
    List<BalanceStatsResponseModel>? balanceStats,
    Failure? error,
  }) = _BalanceStatsState;
  const BalanceStatsState._();
}
