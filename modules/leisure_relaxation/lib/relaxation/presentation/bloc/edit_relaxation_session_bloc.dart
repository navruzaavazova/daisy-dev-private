import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'edit_relaxation_session_event.dart';
part 'edit_relaxation_session_state.dart';
part 'edit_relaxation_session_bloc.freezed.dart';

/// Редактирование существующей сессии (`PATCH /sessions/{id}/`).
class EditRelaxationSessionBloc extends BaseBloc<EditRelaxationSessionEvent, EditRelaxationSessionState> {
  EditRelaxationSessionBloc({
    required PatchRelaxationSessionUseCase patchSessionUseCase,
  })  : _patchSessionUseCase = patchSessionUseCase,
        super(const EditRelaxationSessionState()) {
    on<PatchRelaxationSessionEvent>(_patch);
    on<ResetEditRelaxationSessionEvent>(
      (_, emit) => emit(const EditRelaxationSessionState()),
    );
  }

  final PatchRelaxationSessionUseCase _patchSessionUseCase;

  Future<void> _patch(
    PatchRelaxationSessionEvent event,
    Emitter<EditRelaxationSessionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
        error: null,
        message: null,
      ),
    );

    final result = await _patchSessionUseCase(
      PatchRelaxationSessionParams(
        id: event.id,
        title: event.title,
        description: event.description,
        kind: event.kind,
        startTime: event.startTime,
        endTime: event.endTime,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          // Текст с бэка полезнее общего сообщения: он объясняет, например,
          // что сессии пересекаются.
          message: f.message,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          session: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
