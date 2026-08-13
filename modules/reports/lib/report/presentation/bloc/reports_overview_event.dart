part of 'reports_overview_bloc.dart';

@immutable
sealed class ReportsOverviewEvent {
  const ReportsOverviewEvent();
}

class FetchReportsOverviewEvent extends ReportsOverviewEvent {
  const FetchReportsOverviewEvent({
    required this.period,
  });

  final ReportPeriod period;
}
