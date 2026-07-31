import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_dashboard_event.dart';
part 'relaxation_dashboard_state.dart';
part 'relaxation_dashboard_bloc.freezed.dart';

/// Данные главного экрана Relaxation: один запрос `/relaxation/dashboard/`
/// закрывает и статистику за день/неделю/месяц, и последние сессии.
class RelaxationDashboardBloc extends BaseBloc<RelaxationDashboardEvent, RelaxationDashboardState> {
  RelaxationDashboardBloc({
    required GetRelaxationDashboardUseCase getDashboardUseCase,
  })  : _getDashboardUseCase = getDashboardUseCase,
        super(const RelaxationDashboardState()) {
    on<FetchRelaxationDashboardEvent>(_fetch);
  }

  final GetRelaxationDashboardUseCase _getDashboardUseCase;

  Future<void> _fetch(
    FetchRelaxationDashboardEvent event,
    Emitter<RelaxationDashboardState> emit,
  ) async {
    final date = event.date ?? state.date ?? DateTime.now();

    emit(
      state.copyWith(
        status: Statuses.loading,
        date: date,
      ),
    );

    final result = await _getDashboardUseCase(
      RelaxationDashboardQueryModel(date: date),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          dashboard: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
