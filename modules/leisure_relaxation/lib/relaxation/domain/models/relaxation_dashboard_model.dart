import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Данные главного экрана Relaxation за одну выбранную дату.
class RelaxationDashboardModel {
  const RelaxationDashboardModel({
    required this.today,
    required this.week,
    required this.month,
    required this.recentSessions,
    this.date,
  });

  final DateTime? date;
  final RelaxationPeriodStatsModel today;
  final RelaxationPeriodStatsModel week;
  final RelaxationPeriodStatsModel month;

  /// До 5 последних сессий, пересекающих выбранный день.
  final List<RelaxationSessionModel> recentSessions;
}
