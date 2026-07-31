part of 'relaxation_dashboard_bloc.dart';

@immutable
abstract class RelaxationDashboardEvent {
  const RelaxationDashboardEvent();
}

/// [date] — локальная дата пользователя. `null` означает «оставить ту, что
/// уже выбрана», а при первой загрузке — сегодня.
class FetchRelaxationDashboardEvent extends RelaxationDashboardEvent {
  const FetchRelaxationDashboardEvent({this.date});

  final DateTime? date;
}
