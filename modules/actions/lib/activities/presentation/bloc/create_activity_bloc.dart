import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'create_activity_event.dart';
part 'create_activity_state.dart';
part 'create_activity_bloc.freezed.dart';

class CreateActivityBloc
    extends BaseBloc<CreateActivityEvent, CreateActivityState> {
  CreateActivityBloc({
    required CreateActivityUseCase createActivityUseCase,
  })  : _createActivityUseCase = createActivityUseCase,
        super(CreateActivityState()) {
    on<SetCreateActivityEvent>(_createActivity);
    on<StartDate>(
      (event, emit) {
        emit(
          state.copyWith(
            startDate: event.date,
          ),
        );
      },
    );
    on<EndDate>(
      (event, emit) {
        emit(
          state.copyWith(
            endDate: event.date,
          ),
        );
      },
    );
  }
  final CreateActivityUseCase _createActivityUseCase;

  Future<void> _createActivity(
    SetCreateActivityEvent event,
    Emitter<CreateActivityState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _createActivityUseCase(ActivityUseCaseParams(
      customActivityId: event.customActivityId,
      event: event.event,
      source: event.source,
      title: event.title,
      startTime: event.startTime,
      endTime: event.endTime,
      subCategory: event.subCategory,
      status: event.status,
    ));

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          eventError: f is ServerFailure ? f.errorDto?.event : null,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          activities: s,
        ),
      ),
    );
  }
}
