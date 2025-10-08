import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'create_event_event.dart';
part 'create_event_state.dart';
part 'create_event_bloc.freezed.dart';

class CreateEventBloc extends BaseBloc<CreateEventEvent, CreateEventState> {
  CreateEventBloc({
    required CreateEventUseCase createEventUseCase,
  })  : _createEventUseCase = createEventUseCase,
        super(CreateEventState()) {
    on<SetCreateEventEvent>(_createEvent);
    on<SelectStartDate>(
      (event, emit) {
        emit(
          state.copyWith(
            startDate: event.date,
          ),
        );
      },
    );
    on<SelectEndDate>(
      (event, emit) {
        emit(
          state.copyWith(
            endDate: event.date,
          ),
        );
      },
    );
  }

  final CreateEventUseCase _createEventUseCase;

  Future<void> _createEvent(
    SetCreateEventEvent event,
    Emitter<CreateEventState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _createEventUseCase(
      EventUseCaseParams(
        customEventId: event.customId,
        title: event.title,
        description: event.description,
        startTime: event.startDate,
        endTime: event.endDate,
        subCategory: event.category,
        status: event.status,
        source: event.source,
        isSyncedWithGoogleCalendar: event.isGoogleSync,
        isSyncedWithAppleCalendar: event.isAppleSync,
        relatedPeople: event.relatedPeople,
      ),
    );
    result.fold(
      onFailure: (f) {
        emit(
          state.copyWith(
            status: Statuses.error,
          ),
        );
      },
      onSuccess: (s) {
        emit(
          state.copyWith(
            status: Statuses.success,
          ),
        );
      },
    );
  }
}
