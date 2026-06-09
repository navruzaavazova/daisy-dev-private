part of 'health_dashboard_bloc.dart';

@freezed
abstract class HealthDashboardState with _$HealthDashboardState {
  const factory HealthDashboardState({
    @Default(Statuses.initial) Statuses status,
    HealthDashboardMetrics? metrics,
  }) = _HealthDashboardState;
  const HealthDashboardState._();
}
