import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UpcomingWidget extends StatefulWidget {
  const UpcomingWidget({
    super.key,
    required this.navigateToAllUpcoming,
  });
  final VoidCallback navigateToAllUpcoming;

  @override
  State<UpcomingWidget> createState() => _UpcomingWidgetState();
}

class _UpcomingWidgetState extends State<UpcomingWidget> {
  List<UpcomingExpenseModel> upcomingExpenses = [
    UpcomingExpenseModel(
      title: 'Pay for rent',
      description:
          'This time I made it in time, but next time it\'s better topostpone it in advance',
      amount: 100,
      dueDate: DateTime(2025, 9, 29),
      category: 'Home',
      isRepetitive: true,
      status: UpcomingExpenseStatus.repetitive,
    ),
    UpcomingExpenseModel(
      title: 'Pay a fine',
      description:
          'There was a sale on steam and i wanted to spend the evening playing it',
      amount: 150,
      dueDate: DateTime(2025, 8, 5),
      category: 'Other',
      isRepetitive: false,
      status: UpcomingExpenseStatus.newExpense,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    const cardHeight = 76.0;
    const cardOffset = 25.0;
    const rightShort = 30.0;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: 7.w,
            right: 7.w,
            bottom: 5.h,
          ),
          child: TextRow(
            leftText: locale.upcomingExpenses,
            rightText: locale.allUpcomingExpenses,
            onTap: widget.navigateToAllUpcoming,
          ),
        ),
        SizedBox(
          height: cardHeight + (upcomingExpenses.length - 1) * cardOffset,
          child: Stack(
            children: upcomingExpenses.asMap().entries.map((entry) {
              final index = entry.key;
              final expense = entry.value;

              final double offset =
                  (upcomingExpenses.length - index - 1) * cardOffset;
              final double opacity =
                  index == upcomingExpenses.length - 1 ? 1.0 : 0.6;
              final bool isTop = index == upcomingExpenses.length - 1;

              return Positioned(
                top: offset,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.only(
                    right: isTop
                        ? 0
                        : rightShort * (upcomingExpenses.length - index - 1),
                    left: isTop ? 0 : 4.w,
                  ),
                  child: Opacity(
                    opacity: opacity,
                    child: UpcomingCard(
                      title: expense.title,
                      category: expense.category,
                      dateTime:
                          DateFormat('dd/MM/yyyy').format(expense.dueDate),
                      amount: expense.amount,
                      isRepetitive: expense.isRepetitive,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
