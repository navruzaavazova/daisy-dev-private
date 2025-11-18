part of 'balance_stats_bloc.dart';

@immutable
abstract class BalanceStatsEvent {
  const BalanceStatsEvent();
}

class SetBalanceStatsEvent extends BalanceStatsEvent {
  const SetBalanceStatsEvent({
    required this.period,
  });
  final String period;
}
