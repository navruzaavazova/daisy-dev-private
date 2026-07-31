part of 'relaxation_dashboard_bloc.dart';

@freezed
abstract class RelaxationDashboardState with _$RelaxationDashboardState {
  const factory RelaxationDashboardState({
    @Default(Statuses.initial) Statuses status,
    RelaxationDashboardModel? dashboard,
    DateTime? date,
    Failure? error,
  }) = _RelaxationDashboardState;

  const RelaxationDashboardState._();
}
