import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Goal input for the finance flow. Keyboard-first (finance doesn't use the mic),
// but keeps the shared interaction-screen best practices from the tasks title
// step: an adaptive borderless heading field, the shell's shared confirm button
// (no in-step CTA), and a live voice-transcript fill if one ever arrives.
//
// Unlike tasks, the target date lives here as an editable chip (default today)
// rather than as its own step, so the widget submits a [FinanceGoalInput] that
// carries both the goal text and the chosen date.
class GoalStepWidget extends StatefulWidget {
  const GoalStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<GoalStepWidget> createState() => _GoalStepWidgetState();
}

class _GoalStepWidgetState extends State<GoalStepWidget>
    with StepSubmitBinding<GoalStepWidget> {
  late final TextEditingController _controller;
  late final FocusNode _focus;
  late DateTime _targetDate;
  StreamSubscription<String>? _transcriptSub;
  Timer? _typewriter;

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => _controller.text.trim().isNotEmpty;

  @override
  void submitStep() => _submit();

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    _focus = FocusNode()..addListener(_handleFocusChange);

    final data = widget.ctx.data;
    final seeded = data is FinanceData ? data.goal : null;
    _targetDate = (data is FinanceData ? data.targetDate : null) ?? _today;
    _controller = TextEditingController(text: seeded ?? '')
      ..addListener(syncStepSubmit);

    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
    initStepSubmit();
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _transcriptSub?.cancel();
    _typewriter?.cancel();
    _focus
      ..removeListener(_handleFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (_focus.hasFocus && (_typewriter?.isActive ?? false)) {
      _typewriter?.cancel();
    }
  }

  void _handleTranscript(String transcript) {
    if (!mounted) return;
    _typewriter?.cancel();
    _controller.text = '';
    final chars = transcript.characters.toList();
    var i = 0;
    _typewriter = Timer.periodic(const Duration(milliseconds: 28), (t) {
      if (!mounted || i >= chars.length) {
        t.cancel();
        return;
      }
      _controller
        ..text = _controller.text + chars[i]
        ..selection = TextSelection.collapsed(offset: _controller.text.length);
      i++;
    });
  }

  // Shrinks the goal font as it grows so a long title stays fully visible.
  double _titleFontSize(String text) {
    final length = text.trim().characters.length;
    if (length <= 28) return 32.sp;
    if (length <= 55) return 26.sp;
    if (length <= 90) return 22.sp;
    if (length <= 140) return 19.sp;
    return 17.sp;
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _focus.unfocus();
    widget.ctx.onSubmit(
      FinanceGoalInput(goal: text, targetDate: _targetDate),
      source: InputSource.keyboard,
    );
  }

  Future<void> _pickDate() async {
    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.themes.colors.bgColors.bgWhite,
      builder: (sheetCtx) {
        var selected = _targetDate;
        final maxHeight = MediaQuery.of(sheetCtx).size.height * 2 / 3;
        return StatefulBuilder(
          builder: (ctx, setSheetState) => Padding(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 24.h,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 24.h,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        'Target date',
                        style: ctx.themes.textStyles.heading.sbHead16.copyWith(
                          color: ctx.themes.colors.textColors.textGrey900,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: CustomCalendar(
                          initialDate: selected,
                          onDateSelected: (date) =>
                              setSheetState(() => selected = date),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  PrimarySolidButton(
                    onPressed: () => Navigator.of(ctx).pop(selected),
                    label: 'Submit',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (picked != null && mounted) {
      setState(() =>
          _targetDate = DateTime(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.ctx.config.question,
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 22.sp,
            color: color.textColors.textBrand900,
          ),
        ),
        SizedBox(height: 24.h),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) {
            return TextField(
              controller: _controller,
              focusNode: _focus,
              minLines: 1,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              style: textStyle.heading.cDSBHead36.copyWith(
                fontSize: _titleFontSize(value.text),
                color: color.textColors.textBrand900,
              ),
              decoration: InputDecoration(
                hintText: 'Add your financial goal',
                hintStyle: textStyle.heading.cDSBHead36.copyWith(
                  fontSize: _titleFontSize(''),
                  color: color.textColors.textBlack.withValues(alpha: 0.2),
                ),
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            );
          },
        ),
        SizedBox(height: 24.h),
        Center(
          child: FinanceDateChip(
            date: _targetDate,
            onEdit: _pickDate,
            // Reset to today rather than clearing — the API always needs a date.
            onClear: _targetDate == _today
                ? null
                : () => setState(() => _targetDate = _today),
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}

/// Editable target-date chip used on the goal step (and shown read-only on the
/// finance confirm screen). Tapping opens the calendar; the trailing action
/// resets to today when a non-today date is selected.
class FinanceDateChip extends StatelessWidget {
  const FinanceDateChip({
    required this.date,
    required this.onEdit,
    this.onClear,
    super.key,
  });

  final DateTime date;
  final VoidCallback onEdit;

  /// Null hides the trailing reset affordance (e.g. when already at today).
  final VoidCallback? onClear;

  String _formatted() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final normalized = DateTime(date.year, date.month, date.day);
    final diff = normalized.difference(today).inDays;
    final suffix = switch (diff) {
      0 => 'Today',
      1 => 'Tomorrow',
      -1 => 'Yesterday',
      _ => DateFormat('EEE').format(normalized),
    };
    return '${DateFormat('d MMM').format(normalized)}, $suffix';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onEdit,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: color.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color.button.bgGrey200),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28.w,
              height: 28.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color.textColors.textBrand700.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                Icons.calendar_today_outlined,
                size: 14.r,
                color: color.textColors.textBrand700,
              ),
            ),
            SizedBox(width: 10.w),
            Text(
              _formatted(),
              style: textStyle.body.cDMBody14.copyWith(
                color: color.textColors.textBlack,
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onClear ?? onEdit,
              child: Padding(
                padding: EdgeInsets.all(4.r),
                child: Icon(
                  onClear != null ? Icons.close : Icons.edit_outlined,
                  size: 16.r,
                  color: color.textColors.textBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
