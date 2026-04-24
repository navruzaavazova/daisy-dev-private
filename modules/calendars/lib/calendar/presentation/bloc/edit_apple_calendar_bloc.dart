import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_apple_calendar_event.dart';
part 'edit_apple_calendar_state.dart';
part 'edit_apple_calendar_bloc.freezed.dart';

class EditAppleCalendarBloc
    extends BaseBloc<EditAppleCalendarEvent, EditAppleCalendarState> {
  EditAppleCalendarBloc({
    required EditEventUseCase editAppleCalendarUseCase,
    required DeleteAppleEventUseCase deleteAppleCalendarUseCase,
  })  : _editAppleCalendarUseCase = editAppleCalendarUseCase,
        _deleteAppleCalendarUseCase = deleteAppleCalendarUseCase,
        super(EditAppleCalendarState()) {
    on<EditAppleEvent>(_editAppleEvent);
    on<DeleteAppleCalendarEvent>(_deleteAppleEvent);
  }

  final EditEventUseCase _editAppleCalendarUseCase;
  final DeleteAppleEventUseCase _deleteAppleCalendarUseCase;

  Future<void> _editAppleEvent(
      EditAppleEvent event, Emitter<EditAppleCalendarState> emit) async {
    emit(
      state.copyWith(
        editStatus: Statuses.loading,
      ),
    );
    final result = await _editAppleCalendarUseCase(
      EditEventUseCaseParams(
        calendarId: event.calendarId,
        appleEventModel: event.appleEvent,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          editStatus: Statuses.error,
          error: f,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          eventResult: s,
          editStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _deleteAppleEvent(DeleteAppleCalendarEvent event,
      Emitter<EditAppleCalendarState> emit) async {
    emit(
      state.copyWith(
        deleteStatus: Statuses.loading,
      ),
    );
    final result = await _deleteAppleCalendarUseCase(
      DeleteEventUseCaseParams(
        eventId: event.eventId,
        calendarId: event.calendarId,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          deleteStatus: Statuses.error,
          error: f,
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
