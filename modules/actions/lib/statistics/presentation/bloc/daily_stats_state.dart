part of 'daily_stats_bloc.dart';

@freezed

abstract class DailyStatsState with _$DailyStatsState {
  const factory DailyStatsState({
    @Default(Statuses.initial) Statuses status,
    List<DailyStatsResponseModel>? dailyStats,
    Failure? error,
  }) = _DailyStatsState;
  const DailyStatsState._();
}