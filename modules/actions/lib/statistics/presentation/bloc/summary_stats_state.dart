part of 'summary_stats_bloc.dart';

@freezed
abstract class SummaryStatsState with _$SummaryStatsState {
  const factory SummaryStatsState({
    @Default(Statuses.initial) final Statuses status,
    final List<SummaryStatsResponseModel>? summaryStats,
    final Failure? error,
  }) = _SummaryStatsState;
  const SummaryStatsState._();
}
