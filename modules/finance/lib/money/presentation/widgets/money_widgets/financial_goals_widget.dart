import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class FinancialGoalsWidget extends StatefulWidget {
  const FinancialGoalsWidget({
    super.key,
    required this.navigateToGoals,
  });
  final VoidCallback navigateToGoals;

  @override
  State<FinancialGoalsWidget> createState() => _FinancialGoalsWidgetState();
}

class _FinancialGoalsWidgetState extends State<FinancialGoalsWidget> {
  List<GoalSliderModel> goals = [
    GoalSliderModel(
      maxValue: 10100,
      currentValue: 8080,
      title: 'Trip to Europe',
    ),
    GoalSliderModel(
      maxValue: 4400,
      currentValue: 1320,
      title: 'New Phone',
    ),
    GoalSliderModel(
      maxValue: 1100,
      currentValue: 495,
      title: 'Equipment upgrade',
    ),
  ];

  int percentage(double maxValue, double currentValue) {
    int result = (100 * (currentValue / maxValue)).toInt();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final color = context.themes.colors;
    return Column(
      spacing: 6.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 7.w,
          ),
          child: TextRow(
            leftText: locale.financialGoals,
            rightText: locale.allGoals,
            onTap: widget.navigateToGoals,
          ),
        ),
        ...goals.map((goal) {
          return EfficiencyLevel(
            value: goal.currentValue.toInt(),
            height: 30.h,
            borderWidth: 1.w,
            fillColor: color.progressColors.darkIndicatorColor,
            bgColor: color.progressColors.highColor.withValues(
              alpha: 0.3,
            ),
            borderColor: color.progressColors.highColor,
            maxValue: goal.maxValue.toInt(),
            child: GoalSliderComponents(
              title: goal.title,
              currentValue: goal.currentValue,
              maxValue: goal.maxValue,
              percentage: percentage(
                goal.maxValue,
                goal.currentValue,
              ),
            ),
          );
        })
      ],
    );
  }
}
