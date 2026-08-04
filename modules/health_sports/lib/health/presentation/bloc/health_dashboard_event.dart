part of 'health_dashboard_bloc.dart';

sealed class HealthDashboardEvent {
  const HealthDashboardEvent();
}

class LoadHealthDashboardMetrics extends HealthDashboardEvent {
  const LoadHealthDashboardMetrics();
}

/// Залить нативные health-данные на бэкенд.
///
/// [force] обходит троттлинг: нужен ручному импорту, но не фоновому заходу
/// на экран.
class SyncHealthToBackend extends HealthDashboardEvent {
  const SyncHealthToBackend({this.force = false});

  final bool force;
}
