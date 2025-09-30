part of 'summary_stats_bloc.dart';

@immutable
abstract class SummaryStatsEvent {
  const SummaryStatsEvent();
}

class SetSummaryStatsEvent extends SummaryStatsEvent {
  const SetSummaryStatsEvent({
    this.startTime,
    this.endTime,
     this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
