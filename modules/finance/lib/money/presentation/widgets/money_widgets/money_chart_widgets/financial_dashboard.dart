import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class FinancialDashboard extends StatefulWidget {
  const FinancialDashboard({
    super.key,
    required this.navigateToAllTransaction,
  });
  final VoidCallback navigateToAllTransaction;

  @override
  _FinancialDashboardState createState() => _FinancialDashboardState();
}

class _FinancialDashboardState extends State<FinancialDashboard> {
  double getCategoryOpacity(String name) {
    final hash = name.hashCode.abs();
    return 0.45 + (hash % 50) / 100; // 0.45 ... 0.95
  }

  final List<ExpenseCategories> expenseCategories = [
    ExpenseCategories(
      name: 'Home',
      amount: 450,
      percentage: 15,
    ),
    ExpenseCategories(
      name: 'Family',
      amount: 750,
      percentage: 25,
    ),
    ExpenseCategories(
      name: 'Food',
      amount: 750,
      percentage: 25,
    ),
    ExpenseCategories(
      name: 'Other',
      amount: 1050,
      percentage: 35,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles.body;
    return Padding(
      padding: EdgeInsets.only(
        left: 8.w,
        right: 8.w,
        top: 11.h,
        bottom: 14.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MoneyCards(
                label: locale.expenses,
                value: '3000',
                currency: locale.aed,
              ),
              SingleLine(
                width: 1.w,
                height: 40.h,
                color: color.button.bgPrimary,
              ),
              MoneyCards(
                label: locale.income,
                value: '7000',
                currency: locale.aed,
              ),
              SingleLine(
                width: 1.w,
                height: 40.h,
                color: color.button.bgPrimary,
              ),
              MoneyCards(
                label: locale.balance,
                value: '4000',
                currency: locale.aed,
              ),
            ],
          ),
          SizedBox(height: 14.h),

          MoneyChartControlling(),

          SizedBox(height: 5.h),

          // Expenses Details
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${locale.expensesDetail}:',
                  style: textStyle.sbBody14,
                ),
                GestureDetector(
                  onTap: widget.navigateToAllTransaction,
                  child: Text(
                    locale.allTransaction,
                    style: textStyle.rBody11.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: color.textColors.textWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Pie Chart and Categories
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Pie Chart
              ExpensesPieChart(
                width: 83.w,
                height: 83.h,
                expenseCategories: expenseCategories,
                getColorOpacity: getCategoryOpacity,
                color: color.button.bgPrimary,
              ),

              Column(
                spacing: 3.h,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: expenseCategories.map((category) {
                  return Row(
                    spacing: 8.w,
                    children: [
                      Container(
                        width: 10.w,
                        height: 10.h,
                        decoration: BoxDecoration(
                          color: color.button.bgPrimary.withValues(
                            alpha: getCategoryOpacity(category.name),
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(
                        width: 50.w,
                        child: Text(
                          category.name,
                          style: textStyle.rBody11.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: color.textColors.textWhite,
                          ),
                        ),
                      ),
                      Text(
                        '${category.percentage}%',
                        style: textStyle.bBody11.copyWith(
                          color: color.textColors.textWhite.withValues(
                            alpha: 0.5,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
              SingleLine(
                width: 1.w,
                height: 77.h,
                color: color.button.bgPrimary,
              ),
              Column(
                spacing: 3.h,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: expenseCategories.map((category) {
                  return RichText(
                    text: TextSpan(children: [
                      TextSpan(
                        text: '${category.amount.toInt()} ',
                        style: textStyle.sbBody14,
                      ),
                      TextSpan(
                        text: locale.aed,
                        style: textStyle.rBody9,
                      ),
                    ]),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
