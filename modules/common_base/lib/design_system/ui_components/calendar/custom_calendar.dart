import 'dart:math' as math;

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomCalendar extends StatelessWidget {
  const CustomCalendar({
    super.key,
    required this.onDateSelected,
    this.initialDate,
  });
  final ValueChanged<DateTime> onDateSelected;
  final DateTime? initialDate;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return BlocProvider<CalendarBloc>(
      create: (_) => CalendarBloc(initialSelectedDate: initialDate)
        ..add(const CalendarInitialized()),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: color.containerColors.bgGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: color.bgColors.bgWhite,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(
            13.r,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: 15.h,
            bottom: 7.h,
            left: 15.w,
            right: 15.w,
          ),
          child: BlocBuilder<CalendarBloc, CalendarState>(
            builder: (context, state) {
              final month = state.currentMonth;
              if (month == null) {
                return const SizedBox.shrink();
              }

              return Column(
                children: [
                  CalendarHeader(
                    currentMonth: month,
                    onPreviousMonth: () => context
                        .read<CalendarBloc>()
                        .add(const PreviousMonthEvent()),
                    onNextMonth: () => context
                        .read<CalendarBloc>()
                        .add(const NextMonthEvent()),
                    onShowMonthYearPicker: () => context
                        .read<CalendarBloc>()
                        .add(const ToggleYearPickerEvent()),
                    isYearPickerVisible: state.isYearPickerVisible,
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  if (state.isYearPickerVisible)
                    _CalendarYearsGrid(
                      selectedYear: month.year,
                      onYearSelected: (year) => context
                          .read<CalendarBloc>()
                          .add(SelectYearEvent(year)),
                    )
                  else ...[
                    WeekRow(),
                    _CalendarDaysGrid(
                      currentMonth: month,
                      selectedDate: state.selectedDate,
                      onDateSelected: (date) {
                        context.read<CalendarBloc>().add(SelectDateEvent(date));
                        onDateSelected(date);
                      },
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CalendarDaysGrid extends StatelessWidget {
  const _CalendarDaysGrid({
    required this.currentMonth,
    required this.onDateSelected,
    this.selectedDate,
  });

  final DateTime currentMonth;
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final days = _generateDays(currentMonth);
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: days.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 9,
      ),
      itemBuilder: (context, index) {
        final date = days[index];

        if (date == null) {
          return const SizedBox.shrink();
        }

        final isSelected = selectedDate != null &&
            date.year == selectedDate!.year &&
            date.month == selectedDate!.month &&
            date.day == selectedDate!.day;
        final normalizedDate = DateTime(date.year, date.month, date.day);
        final isToday = normalizedDate == normalizedToday;
        final isPastDay = normalizedDate.isBefore(normalizedToday);
        final textColor = isToday
            ? color.textColors.textBrand700
            : isPastDay
                ? color.textColors.textBlack.withValues(
                    alpha: 0.5,
                  )
                : color.textColors.textBlack;

        return GestureDetector(
          onTap: () => onDateSelected(date),
          child: Container(
            alignment: Alignment.center,
            decoration: isSelected
                ? BoxDecoration(
                    border: Border.all(
                      color: color.textColors.textBrand700,
                      width: 1.5,
                    ),
                    shape: BoxShape.circle,
                  )
                : null,
            child: Text(
              '${date.day}',
              style: isToday
                  ? textStyle.body.cDSBBody18.copyWith(
                      color: color.textColors.textBrand700,
                    )
                  : textStyle.body.cDMBody14.copyWith(
                      color: textColor,
                    ),
            ),
          ),
        );
      },
    );
  }

  List<DateTime?> _generateDays(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final leadingEmptyCells = firstDay.weekday - 1;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;

    final monthDays = List<DateTime>.generate(
      daysInMonth,
      (index) => DateTime(month.year, month.month, index + 1),
    );

    final totalBeforeTrailing = leadingEmptyCells + monthDays.length;
    final trailingEmptyCells = (7 - (totalBeforeTrailing % 7)) % 7;

    return [
      ...List<DateTime?>.filled(leadingEmptyCells, null),
      ...monthDays,
      ...List<DateTime?>.filled(trailingEmptyCells, null),
    ];
  }
}

/// Сетка лет, которая показывается вместо дней по тапу на заголовок.
///
/// Высота совпадает с месяцем из 6 недель (та же геометрия, что у
/// [_CalendarDaysGrid]), поэтому карточка не прыгает при переключении. Видно
/// ровно 5 рядов, остальные доступны внутренним скроллом; при открытии
/// выбранный год стоит в центральном ряду.
class _CalendarYearsGrid extends StatefulWidget {
  const _CalendarYearsGrid({
    required this.selectedYear,
    required this.onYearSelected,
  });

  final int selectedYear;
  final ValueChanged<int> onYearSelected;

  @override
  State<_CalendarYearsGrid> createState() => _CalendarYearsGridState();
}

class _CalendarYearsGridState extends State<_CalendarYearsGrid> {
  /// Сколько лет в каждую сторону от текущего. Если календарь открыт на году
  /// за пределами диапазона, диапазон расширяется до него.
  static const int _yearsAround = 50;
  static const int _columns = 3;
  static const int _visibleRows = 5;

  // Геометрия сетки дней — для расчёта высоты 6-недельного месяца.
  static const int _dayColumns = 7;
  static const int _maxWeekRows = 6;
  static const double _mainAxisSpacing = 8;
  static const double _crossAxisSpacing = 9;

  late final List<int> _years;
  ScrollController? _controller;

  @override
  void initState() {
    super.initState();
    final currentYear = DateTime.now().year;
    final first = math.min(currentYear - _yearsAround, widget.selectedYear);
    final last = math.max(currentYear + _yearsAround, widget.selectedYear);
    _years = [for (var year = first; year <= last; year++) year];
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  /// Смещение, при котором ряд выбранного года — центральный из видимых.
  /// Зависит от высоты ряда, а она известна только после layout, поэтому
  /// контроллер создаётся лениво в первом билде [LayoutBuilder].
  double _initialOffset(double rowExtent) {
    final step = rowExtent + _mainAxisSpacing;
    final rows = (_years.length / _columns).ceil();
    final selectedRow = _years.indexOf(widget.selectedYear) ~/ _columns;
    final maxOffset = math.max(0, rows - _visibleRows) * step;
    final offset = (selectedRow - _visibleRows ~/ 2) * step;
    return offset.clamp(0, maxOffset).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final currentYear = DateTime.now().year;

    return LayoutBuilder(
      builder: (context, constraints) {
        final dayCell = (constraints.maxWidth -
                (_dayColumns - 1) * _crossAxisSpacing) /
            _dayColumns;
        final height =
            _maxWeekRows * dayCell + (_maxWeekRows - 1) * _mainAxisSpacing;
        final rowExtent =
            (height - (_visibleRows - 1) * _mainAxisSpacing) / _visibleRows;
        final controller = _controller ??= ScrollController(
          initialScrollOffset: _initialOffset(rowExtent),
        );

        return SizedBox(
          height: height,
          child: GridView.builder(
            controller: controller,
            padding: EdgeInsets.zero,
            itemCount: _years.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _columns,
              mainAxisExtent: rowExtent,
              mainAxisSpacing: _mainAxisSpacing,
              crossAxisSpacing: _crossAxisSpacing,
            ),
            itemBuilder: (context, index) {
              final year = _years[index];
              final isSelected = year == widget.selectedYear;
              final isCurrent = year == currentYear;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => widget.onYearSelected(year),
                child: Container(
                  alignment: Alignment.center,
                  decoration: isSelected
                      ? BoxDecoration(
                          border: Border.all(
                            color: color.textColors.textBrand700,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(rowExtent / 2),
                        )
                      : null,
                  child: Text(
                    '$year',
                    style: isCurrent
                        ? textStyle.body.cDSBBody18.copyWith(
                            color: color.textColors.textBrand700,
                          )
                        : textStyle.body.cDMBody16.copyWith(
                            color: color.textColors.textBlack,
                          ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
