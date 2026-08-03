import 'package:common_base/common_base.dart';
import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/shared/flow_review_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Review step shown before a finance goal is committed. Uses the shared
/// [FlowReviewCard] so the confirmation looks and behaves consistently with the
/// other categories (task, meet-up, relax): the user checks the details, taps
/// any field to fix it, then commits via the shell's shared confirm button.
class FinanceConfirmSheet extends StatelessWidget {
  const FinanceConfirmSheet({
    required this.data,
    required this.onEditStep,
    super.key,
  });

  final FinanceData data;
  final OnEditStep onEditStep;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final date = data.targetDate;
    final budget = data.budget;

    return SingleChildScrollView(
      // No horizontal padding: the interaction shell already insets the pane.
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Does this look right?',
              textAlign: TextAlign.center,
              style: textStyles.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Tap any field to change it.',
              textAlign: TextAlign.center,
              style: textStyles.body.sfRBody14.copyWith(
                color: colors.textColors.textGrey700,
              ),
            ),
            SizedBox(height: 20.h),
            FlowReviewCard(
              rows: [
                FlowReviewRow(
                  label: 'Goal',
                  value: data.goal ?? 'Not set',
                  onEdit: () => onEditStep(const GoalStep()),
                ),
                FlowReviewRow(
                  label: 'Date',
                  // Date is captured on the goal step — edit it there.
                  value: date != null
                      ? DateFormat('EEE, d MMM yyyy').format(date)
                      : 'Not set',
                  onEdit: () => onEditStep(const GoalStep()),
                ),
                FlowReviewRow(
                  label: 'Budget',
                  value: budget != null ? _money(budget) : 'Not set',
                  onEdit: () => onEditStep(const BudgetStep()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _money(double v) {
    final whole = v == v.roundToDouble();
    return '\$${whole ? v.toStringAsFixed(0) : v.toStringAsFixed(2)}';
  }
}
