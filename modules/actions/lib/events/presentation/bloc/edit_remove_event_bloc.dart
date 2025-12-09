import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_remove_event_event.dart';
part 'edit_remove_event_state.dart';
part 'edit_remove_event_bloc.freezed.dart';

class EditRemoveEventBloc
    extends BaseBloc<EditRemoveEventEvent, EditRemoveEventState> {
  EditRemoveEventBloc({
    required PutEventUseCase putEventUseCase,
    required DeleteEventUseCase deleteEventUseCase,
  })  : _putEventUseCase = putEventUseCase,
        _deleteEventUseCase = deleteEventUseCase,
        super(EditRemoveEventState()) {
    on<SetEditEventEvent>(_editEvent);
    on<DeleteEventEvent>(_deleteEvent);
    on<EventStartDate>(
      (event, emit) {
        emit(
          state.copyWith(
            startDate: event.date,
          ),
        );
      },
    );
    on<EventEndDate>(
      (event, emit) {
        emit(
          state.copyWith(
            endDate: event.date,
          ),
        );
      },
    );
  }

  final PutEventUseCase _putEventUseCase;
  final DeleteEventUseCase _deleteEventUseCase;

  Future<void> _editEvent(
      SetEditEventEvent event, Emitter<EditRemoveEventState> emit) async {
    emit(
      state.copyWith(
        editStatus: Statuses.loading,
      ),
    );

    final result = await _putEventUseCase(PatchEventUseCasParams(
      customEventId: event.customId,
      task: null,
      title: event.title,
      description: event.description,
      startTime: event.startDate,
      endTime: event.endDate,
      source: event.source,
      subCategory: event.category,
      status: event.status,
      isSyncedWithGoogleCalendar: event.isGoogleSync,
      isSyncedWithAppleCalendar: event.isAppleSync,
      relatedPeople: [],
      id: event.id,
    ));
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          editStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          eventModel: s,
          editStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _deleteEvent(
      DeleteEventEvent event, Emitter<EditRemoveEventState> emit) async {
    emit(
      state.copyWith(
        deleteStatus: Statuses.loading,
      ),
    );

    final result = await _deleteEventUseCase(
      EventId(
        id: event.id.id,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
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
