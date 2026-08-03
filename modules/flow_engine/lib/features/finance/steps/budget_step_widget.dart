import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Budget input for the finance flow: a large, centered "$0" amount the user
// types, matching the design. Keyboard-first; the shell's shared confirm button
// commits once the field parses to a positive number (via StepSubmitBinding).
class BudgetStepWidget extends StatefulWidget {
  const BudgetStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<BudgetStepWidget> createState() => _BudgetStepWidgetState();
}

class _BudgetStepWidgetState extends State<BudgetStepWidget>
    with StepSubmitBinding<BudgetStepWidget> {
  late final TextEditingController _controller;
  late final FocusNode _focus;

  double? get _value =>
      double.tryParse(_controller.text.replaceAll(',', '.'));

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => (_value ?? 0) > 0;

  @override
  void submitStep() => _submit();

  @override
  void initState() {
    super.initState();
    _focus = FocusNode();
    final data = widget.ctx.data;
    final seeded = data is FinanceData ? data.budget : null;
    _controller = TextEditingController(
      text: seeded != null ? _trimZeros(seeded) : '',
    )..addListener(syncStepSubmit);
    initStepSubmit();
    // Focused text-entry step — raise the keyboard immediately.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  static String _trimZeros(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  void _submit() {
    final value = _value;
    if (value == null || value <= 0) return;
    _focus.unfocus();
    widget.ctx.onSubmit(value, source: InputSource.keyboard);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    final amountStyle = textStyle.heading.cDSBHead36.copyWith(
      fontSize: 48.sp,
      color: color.textColors.textBrand900,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.ctx.config.question,
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 22.sp,
            color: color.textColors.textBrand900,
          ),
        ),
        SizedBox(height: 40.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(r'$', style: amountStyle),
            IntrinsicWidth(
              child: TextField(
                controller: _controller,
                focusNode: _focus,
                autofocus: true,
                textAlign: TextAlign.center,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                style: amountStyle,
                decoration: InputDecoration(
                  hintText: '0',
                  hintStyle: amountStyle.copyWith(
                    color: color.textColors.textBlack.withValues(alpha: 0.2),
                  ),
                  isCollapsed: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 24.h),
        Text(
          'You can modify this later.',
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textBrand900.withValues(alpha: 0.6),
          ),
        ),
         SizedBox(height: 16.h),
      ],
    );
  }
}
