part of 'edit_apple_calendar_bloc.dart';


@freezed
abstract class EditAppleCalendarState with _$EditAppleCalendarState {
  const factory EditAppleCalendarState({
    @Default(Statuses.initial) Statuses editStatus,
    @Default(Statuses.initial) Statuses deleteStatus,
    String? eventResult,
    Failure? error,
  }) = _EditAppleCalendarState;
  const EditAppleCalendarState._();
}
