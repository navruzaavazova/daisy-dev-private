part of 'get_health_stats_bloc.dart';


@freezed
abstract class GetHealthStatsState with _$GetHealthStatsState {
  const factory GetHealthStatsState({
    @Default(Statuses.initial) final Statuses status,
    final HealthStatsModel? healthStats,
    final Failure? error,
  }) = _GetHealthStatsState;
  const GetHealthStatsState._();
}
