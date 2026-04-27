part of 'daily_stats_bloc.dart';

@freezed
abstract class DailyStatsState with _$DailyStatsState {
  const factory DailyStatsState({
    @Default(Statuses.initial) final Statuses status,
    final List<DailyStatsResponseModel>? dailyStats,
    final Failure? error,
  }) = _DailyStatsState;
  const DailyStatsState._();
}
