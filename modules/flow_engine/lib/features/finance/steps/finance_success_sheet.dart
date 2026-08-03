import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flutter/material.dart';

/// Confirmation popup shown after a finance goal is successfully created.
/// Mirrors [TaskSuccessSheet]; presented as a modal bottom sheet by the
/// interaction screen on `FlowComplete`.
class FinanceSuccessSheet extends StatelessWidget {
  const FinanceSuccessSheet({required this.data, super.key});

  final FinanceData data;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 32.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 17.5.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SuccessCheck(size: 75),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: 'Your financial goal has been created!\n\n',
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  text: '"${data.goal}" is now being tracked.',
                  style: textStyle.body.sfRBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
          PrimarySolidButton(
            onPressed: () => Navigator.of(context).pop(),
            label: 'Go to Finance',
          ),
        ],
      ),
    );
  }
}
