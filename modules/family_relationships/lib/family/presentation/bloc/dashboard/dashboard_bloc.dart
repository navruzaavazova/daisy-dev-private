import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/dashboard_data.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:network/network.dart';

/// Drives the family dashboard (activity chart + relationship scores) for a
/// selected week. Loads the current week on creation; [ShiftDashboardWeekEvent]
/// moves the window and refetches.
class DashboardBloc extends BaseBloc<DashboardEvent, DashboardState> {
  DashboardBloc({required GetDashboardUseCase getDashboardUseCase})
      : _getDashboardUseCase = getDashboardUseCase,
        super(DashboardState(weekStart: mondayOf(DateTime.now()))) {
    on<LoadDashboardEvent>(_onLoad);
    on<ShiftDashboardWeekEvent>(_onShift);
  }

  final GetDashboardUseCase _getDashboardUseCase;

  /// Monday (local, midnight) of the week containing [d].
  static DateTime mondayOf(DateTime d) {
    final date = DateTime(d.year, d.month, d.day);
    return date.subtract(Duration(days: date.weekday - 1));
  }

  Future<void> _onLoad(
    LoadDashboardEvent event,
    Emitter<DashboardState> emit,
  ) =>
      _fetch(state.weekStart, emit);

  Future<void> _onShift(
    ShiftDashboardWeekEvent event,
    Emitter<DashboardState> emit,
  ) =>
      _fetch(state.weekStart.add(Duration(days: 7 * event.deltaWeeks)), emit);

  Future<void> _fetch(DateTime weekStart, Emitter<DashboardState> emit) async {
    // Keep prior data visible while the new week loads (avoids a flicker).
    emit(state.copyWith(
      status: Statuses.loading,
      weekStart: weekStart,
      error: null,
    ));

    // Day-bucketed UTC range; end is the exclusive upper bound (next Monday).
    final start = DateTime.utc(weekStart.year, weekStart.month, weekStart.day);
    final end = start.add(const Duration(days: 7));

    final result = await _getDashboardUseCase(
      DashboardParams(startTime: start, endTime: end),
    );
    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (d) =>
          emit(state.copyWith(status: Statuses.success, data: d)),
    );
  }
}

abstract class DashboardEvent {
  const DashboardEvent();
}

class LoadDashboardEvent extends DashboardEvent {
  const LoadDashboardEvent();
}

class ShiftDashboardWeekEvent extends DashboardEvent {
  const ShiftDashboardWeekEvent(this.deltaWeeks);

  /// -1 for previous week, +1 for next.
  final int deltaWeeks;
}

class DashboardState {
  const DashboardState({
    required this.weekStart,
    this.status = Statuses.initial,
    this.data,
    this.error,
  });

  final Statuses status;

  /// Monday (local, midnight) of the displayed week.
  final DateTime weekStart;
  final DashboardData? data;
  final Failure? error;

  /// Inclusive last day of the displayed week (the Sunday).
  DateTime get weekEnd => weekStart.add(const Duration(days: 6));

  bool get isInitialLoading => data == null && (status.isLoading || status == Statuses.initial);
  bool get hasError => status.isError && data == null;

  /// Future weeks aren't navigable.
  bool get canGoNext {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentMonday = today.subtract(Duration(days: today.weekday - 1));
    return weekStart.isBefore(currentMonday);
  }

  DashboardState copyWith({
    Statuses? status,
    DateTime? weekStart,
    DashboardData? data,
    Failure? error,
  }) {
    return DashboardState(
      status: status ?? this.status,
      weekStart: weekStart ?? this.weekStart,
      data: data ?? this.data,
      error: error,
    );
  }
}
