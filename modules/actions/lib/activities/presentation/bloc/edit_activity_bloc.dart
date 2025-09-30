import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_activity_event.dart';
part 'edit_activity_state.dart';
part 'edit_activity_bloc.freezed.dart';

class EditActivityBloc extends BaseBloc<EditActivityEvent, EditActivityState> {
  EditActivityBloc(
      {required PutActivityUseCase putActivityUseCase,
      required DeleteActivityUseCase deleteActivityUseCase})
      : _deleteActivityUseCase = deleteActivityUseCase,
        _putActivityUseCase = putActivityUseCase,
        super(EditActivityState()) {
    on<SetEditActivityEvent>(_editActivity);
    on<DeleteActivityEvent>(_deleteActivity);
    on<EditStartDate>(
      (event, emit) {
        emit(
          state.copyWith(
            startDate: event.date,
          ),
        );
      },
    );
    on<EditEndDate>(
      (event, emit) {
        emit(
          state.copyWith(
            endDate: event.date,
          ),
        );
      },
    );
  }

  final PutActivityUseCase _putActivityUseCase;
  final DeleteActivityUseCase _deleteActivityUseCase;
  Future<void> _editActivity(
      SetEditActivityEvent event, Emitter<EditActivityState> emit) async {
    emit(
      state.copyWith(
        editStatus: Statuses.loading,
      ),
    );

    final result = await _putActivityUseCase(
      PatchActivityUseCaseParams(
        customActivityId: event.customActivityId,
        activityId: event.activityId,
        eventId: event.event,
        title: event.title,
        startTime: event.startTime,
        endTime: event.endTime,
        subCategory: event.subCategory,
        status: event.status,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          eventError: f is ServerFailure ? f.errorDto?.event : null,
          error: f,
          editStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          activities: s,
          editStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _deleteActivity(
      DeleteActivityEvent event, Emitter<EditActivityState> emit) async {
    emit(
      state.copyWith(
        deleteStatus: Statuses.loading,
      ),
    );

    final result = await _deleteActivityUseCase(
      ActivityId(
        id: event.activityId.id,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          eventError: f is ServerFailure ? f.errorDto?.event : null,
          error: f,
          deleteStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          deleteStatus: Statuses.success,
        ),
      ),
    );
  }
}
