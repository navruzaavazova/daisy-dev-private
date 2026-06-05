part of 'get_health_stats_bloc.dart';

@immutable
abstract class GetHealthStatsEvent {
  const GetHealthStatsEvent();
}

class SetGetHealthStatsEvent extends GetHealthStatsEvent {
  const SetGetHealthStatsEvent({
    this.startTime,
    this.endTime,
    this.categoryId,
    this.source,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
  final String? source;
}
