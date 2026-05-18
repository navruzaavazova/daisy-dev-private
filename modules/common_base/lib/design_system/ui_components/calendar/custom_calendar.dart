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
                    onShowMonthYearPicker: () {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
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
