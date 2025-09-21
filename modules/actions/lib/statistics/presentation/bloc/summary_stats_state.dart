part of 'summary_stats_bloc.dart';

@freezed
abstract class SummaryStatsState with _$SummaryStatsState {
  const factory SummaryStatsState({
    @Default(Statuses.initial) Statuses status,
    List<SummaryStatsResponseModel>? summaryStats,
    Failure? error,
  }) = _SummaryStatsState;
  const SummaryStatsState._();
}
