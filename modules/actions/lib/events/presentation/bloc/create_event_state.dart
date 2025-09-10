part of 'create_event_bloc.dart';

@freezed
abstract class CreateEventState with _$CreateEventState {
  const factory CreateEventState({
    @Default(Statuses.initial) Statuses status,
    EventResponseModel? eventModel,
    Failure? error,
  }) = _CreateEventState;
  const CreateEventState._();
}