part of 'daily_stats_bloc.dart';

@immutable
abstract class DailyStatsEvent {
  const DailyStatsEvent();
}

class SetDailyStatsEvent extends DailyStatsEvent {
  const SetDailyStatsEvent({
    this.startTime,
    this.endTime,
    this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
