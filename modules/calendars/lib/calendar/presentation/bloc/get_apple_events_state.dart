part of 'get_apple_events_bloc.dart';

@freezed
abstract class GetAppleEventsState with _$GetAppleEventsState {
  const factory GetAppleEventsState({
    @Default(Statuses.initial) Statuses status,
    List<AppleEventModel>? events,
    Failure? error,
  }) = _GetAppleEventsState;
  const GetAppleEventsState._();
}
