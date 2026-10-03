import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'calendar_event.dart';
part 'calendar_state.dart';
part 'calendar_bloc.freezed.dart';

CalendarState _createInitialCalendarState([DateTime? initialSelectedDate]) {
  final anchor = initialSelectedDate ?? DateTime.now();
  final month = DateTime(anchor.year, anchor.month, 1);
  return CalendarState(
    currentMonth: month,
    dates: _generateDaysForMonth(month),
    selectedDate: initialSelectedDate,
  );
}

List<DateTime> _generateDaysForMonth(DateTime month) {
  final firstDay = DateTime(month.year, month.month, 1);
  final startWeekday = firstDay.weekday;

  final start = firstDay.subtract(Duration(days: startWeekday - 1));

  return List.generate(42, (index) {
    return start.add(Duration(days: index));
  });
}

class CalendarBloc extends BaseBloc<CalendarEvent, CalendarState> {
  CalendarBloc({DateTime? initialSelectedDate})
      : super(_createInitialCalendarState(initialSelectedDate)) {
    on<CalendarInitialized>(_onInit);
    on<NextMonthEvent>(_onNextMonth);
    on<PreviousMonthEvent>(_onPreviousMonth);
    on<SelectDateEvent>(_onSelectDate);
    on<ToggleYearPickerEvent>(_onToggleYearPicker);
    on<SelectYearEvent>(_onSelectYear);
  }

  Future<void> _onInit(
    CalendarInitialized event,
    Emitter<CalendarState> emit,
  ) async {
    final month = state.currentMonth ?? DateTime.now();
    final normalized = DateTime(month.year, month.month, 1);

    emit(state.copyWith(
      currentMonth: normalized,
      dates: _generateDaysForMonth(normalized),
    ));
  }

  Future<void> _onNextMonth(
    NextMonthEvent event,
    Emitter<CalendarState> emit,
  ) async {
    final nextMonth =
        DateTime(state.currentMonth!.year, state.currentMonth!.month + 1);

    emit(state.copyWith(
      currentMonth: nextMonth,
      dates: _generateDaysForMonth(nextMonth),
    ));
  }

  Future<void> _onPreviousMonth(
    PreviousMonthEvent event,
    Emitter<CalendarState> emit,
  ) async {
    final prevMonth =
        DateTime(state.currentMonth!.year, state.currentMonth!.month - 1);

    emit(state.copyWith(
      currentMonth: prevMonth,
      dates: _generateDaysForMonth(prevMonth),
    ));
  }

  Future<void> _onSelectDate(
    SelectDateEvent event,
    Emitter<CalendarState> emit,
  ) async {
    emit(state.copyWith(
      selectedDate: event.date,
    ));
  }

  Future<void> _onToggleYearPicker(
    ToggleYearPickerEvent event,
    Emitter<CalendarState> emit,
  ) async {
    emit(state.copyWith(
      isYearPickerVisible: !state.isYearPickerVisible,
    ));
  }

  /// Меняется только год: месяц остаётся тем же, сетка возвращается к дням.
  /// Выбранную дату не трогаем — это лишь навигация по календарю.
  Future<void> _onSelectYear(
    SelectYearEvent event,
    Emitter<CalendarState> emit,
  ) async {
    final month = (state.currentMonth ?? DateTime.now()).month;
    final yearMonth = DateTime(event.year, month);

    emit(state.copyWith(
      currentMonth: yearMonth,
      dates: _generateDaysForMonth(yearMonth),
      isYearPickerVisible: false,
    ));
  }
}
