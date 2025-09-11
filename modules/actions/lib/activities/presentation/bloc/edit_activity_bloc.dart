import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_activity_event.dart';
part 'edit_activity_state.dart';
part 'edit_activity_bloc.freezed.dart';

class EditActivityBloc extends Bloc<EditActivityEvent, EditActivityState> {
  EditActivityBloc({
    required PutActivityUseCase putActivityUseCase,
  })  : _putActivityUseCase = putActivityUseCase,
        super(EditActivityState()) {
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
  Future<void> editActivity(
      SetEditActivityEvent event, Emitter<EditActivityState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _putActivityUseCase(
      PatchActivityUseCaseParams(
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
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          activities: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
