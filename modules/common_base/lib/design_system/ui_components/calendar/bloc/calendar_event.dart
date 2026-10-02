part of 'calendar_bloc.dart';

sealed class CalendarEvent {
  const CalendarEvent();
}

class CalendarInitialized extends CalendarEvent {
  const CalendarInitialized();
}

class NextMonthEvent extends CalendarEvent {
  const NextMonthEvent();
}

class PreviousMonthEvent extends CalendarEvent {
  const PreviousMonthEvent();
}

class SelectDateEvent extends CalendarEvent {
  const SelectDateEvent(this.date);

  final DateTime date;
}

/// Переключает сетку дней ↔ сетку лет (тап по «месяц год» в хедере).
class ToggleYearPickerEvent extends CalendarEvent {
  const ToggleYearPickerEvent();
}

class SelectYearEvent extends CalendarEvent {
  const SelectYearEvent(this.year);

  final int year;
}
