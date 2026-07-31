import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_goal_event.dart';
part 'relaxation_goal_state.dart';
part 'relaxation_goal_bloc.freezed.dart';

/// Создание, изменение и удаление цели отдыха.
///
/// Список целей блок не грузит: dashboard уже отдаёт `today.goals` / `week.goals`
/// вместе с `id`, поэтому шит сидируется из стейта экрана.
class RelaxationGoalBloc extends BaseBloc<RelaxationGoalEvent, RelaxationGoalState> {
  RelaxationGoalBloc({
    required UpsertRelaxationGoalUseCase upsertGoalUseCase,
    required DeleteRelaxationGoalUseCase deleteGoalUseCase,
  })  : _upsertGoalUseCase = upsertGoalUseCase,
        _deleteGoalUseCase = deleteGoalUseCase,
        super(const RelaxationGoalState()) {
    on<SaveRelaxationGoalEvent>(_save);
    on<DeleteRelaxationGoalEvent>(_delete);
    on<ResetRelaxationGoalEvent>(
      (_, emit) => emit(const RelaxationGoalState()),
    );
  }

  final UpsertRelaxationGoalUseCase _upsertGoalUseCase;
  final DeleteRelaxationGoalUseCase _deleteGoalUseCase;

  Future<void> _save(
    SaveRelaxationGoalEvent event,
    Emitter<RelaxationGoalState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
        error: null,
        message: null,
      ),
    );

    final result = await _upsertGoalUseCase(
      UpsertRelaxationGoalParams(
        id: event.id,
        kind: event.kind,
        period: event.period,
        targetMinutes: event.targetMinutes,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          message: f.message,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          goal: s,
          status: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _delete(
    DeleteRelaxationGoalEvent event,
    Emitter<RelaxationGoalState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
        error: null,
        message: null,
      ),
    );

    final result = await _deleteGoalUseCase(event.id);

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          message: f.message,
          status: Statuses.error,
        ),
      ),
      // Удалённой цели больше нет — обнуляем, чтобы шит не показывал её как
      // сохранённую.
      onSuccess: (_) => emit(
        const RelaxationGoalState(status: Statuses.success),
      ),
    );
  }
}
