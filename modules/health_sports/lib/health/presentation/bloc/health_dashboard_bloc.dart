import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:talker/talker.dart';

part 'health_dashboard_event.dart';
part 'health_dashboard_state.dart';
part 'health_dashboard_bloc.freezed.dart';

class HealthDashboardBloc
    extends BaseBloc<HealthDashboardEvent, HealthDashboardState> {
  HealthDashboardBloc({
    required HealthDashboardService dashboardService,
    required HealthSyncCoordinator syncCoordinator,
    required Talker logger,
  })  : _dashboardService = dashboardService,
        _syncCoordinator = syncCoordinator,
        _logger = logger,
        super(const HealthDashboardState()) {
    on<LoadHealthDashboardMetrics>(_onLoad);
    on<SyncHealthToBackend>(_onSyncToBackend);
  }

  final HealthDashboardService _dashboardService;
  final HealthSyncCoordinator _syncCoordinator;
  final Talker _logger;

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

  /// Фоновая заливка нативных данных на бэкенд.
  ///
  /// Намеренно не трогает [state]: синк — побочная задача экрана, и его сбой
  /// (нет сети, отозвано разрешение) не должен показывать дашборду ошибку,
  /// когда сами метрики читаются локально из HealthKit / Health Connect и
  /// прекрасно отрисовались. Троттлинг и защита от параллельных прогонов
  /// живут в [HealthBackendSyncService], так что повторный заход на экран
  /// безопасен.
  Future<void> _onSyncToBackend(
    SyncHealthToBackend event,
    Emitter<HealthDashboardState> emit,
  ) async {
    try {
      final result = await _syncCoordinator.sync(force: event.force);
      if (result == null) return;
      _logger.info(
        'health backend sync: ${result.status.name}, '
        'activities=${result.createdActivities}, '
        'records=${result.createdRecords}, '
        'failed=${result.failedBuckets}',
      );
    } catch (e, st) {
      _logger.handle(e, st, 'health backend sync failed');
    }
  }
}
