part of 'health_dashboard_bloc.dart';

sealed class HealthDashboardEvent {
  const HealthDashboardEvent();
}

class LoadHealthDashboardMetrics extends HealthDashboardEvent {
  const LoadHealthDashboardMetrics();
}
