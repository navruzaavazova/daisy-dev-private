import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';

part 'health_dashboard_event.dart';
part 'health_dashboard_state.dart';
part 'health_dashboard_bloc.freezed.dart';

class HealthDashboardBloc
    extends BaseBloc<HealthDashboardEvent, HealthDashboardState> {
  HealthDashboardBloc({
    required HealthDashboardService dashboardService,
  })  : _dashboardService = dashboardService,
        super(const HealthDashboardState()) {
    on<LoadHealthDashboardMetrics>(_onLoad);
  }

  final HealthDashboardService _dashboardService;

  Future<void> _onLoad(
    LoadHealthDashboardMetrics event,
    Emitter<HealthDashboardState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));

    try {
      final metrics = await _dashboardService.fetchMetrics();
      emit(
        state.copyWith(
          status: Statuses.success,
          metrics: metrics,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: Statuses.error));
    }
  }
}
