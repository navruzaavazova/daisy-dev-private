part of 'add_apple_event_bloc.dart';

@freezed
abstract class AddAppleEventState with _$AddAppleEventState {
  const factory AddAppleEventState({
    @Default(Statuses.initial) Statuses status,
    String? eventResult,
    Failure? error,
  }) = _AddAppleEventState;
  const AddAppleEventState._();
}
