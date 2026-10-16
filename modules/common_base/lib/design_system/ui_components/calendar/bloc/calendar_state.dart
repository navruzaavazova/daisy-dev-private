part of 'calendar_bloc.dart';

@freezed
abstract class CalendarState with _$CalendarState {
  const factory CalendarState({
    final DateTime? currentMonth,
    final List<DateTime>? dates,
    final DateTime? selectedDate,
    @Default(false) final bool isYearPickerVisible,
    final Failure? error,
  }) = _CalendarState;
  const CalendarState._();
}
