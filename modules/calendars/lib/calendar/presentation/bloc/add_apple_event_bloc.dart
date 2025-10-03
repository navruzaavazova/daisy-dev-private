import 'dart:async';

import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'add_apple_event_event.dart';
part 'add_apple_event_state.dart';
part 'add_apple_event_bloc.freezed.dart';

class AddAppleEventBloc extends Bloc<AddAppleEventEvent, AddAppleEventState> {
  AddAppleEventBloc({
    required AddEventsUseCase addEventsUseCase,
  })  : _addEventsUseCase = addEventsUseCase,
        super(AddAppleEventState()) {
    on<AddAppleEvent>(_addEvent); 
  }

  final AddEventsUseCase _addEventsUseCase;

  Future<void> _addEvent(
      AddAppleEvent event, Emitter<AddAppleEventState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _addEventsUseCase(
      AddEventUseCaseParams(
        calendarId: event.calendarId,
        title: event.title,
        startTime: event.startTime,
        endTime: event.endTime,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
          error: f,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          eventResult: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
