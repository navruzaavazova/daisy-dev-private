part of 'summary_stats_bloc.dart';

@immutable
abstract class SummaryStatsEvent {
  const SummaryStatsEvent();
}

class SetSummaryStatsEvent extends SummaryStatsEvent {
  const SetSummaryStatsEvent({
    required this.startTime,
    required this.endTime,
    required this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
