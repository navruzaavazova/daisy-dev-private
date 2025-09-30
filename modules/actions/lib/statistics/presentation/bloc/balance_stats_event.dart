part of 'balance_stats_bloc.dart';

@immutable
abstract class BalanceStatsEvent {
  const BalanceStatsEvent();
}

class SetBalanceStatsEvent extends BalanceStatsEvent {
  const SetBalanceStatsEvent({
   this.startTime,
    this.endTime,
    this.categoryId,
  });
  final DateTime? startTime;
  final DateTime? endTime;
  final int? categoryId;
}
