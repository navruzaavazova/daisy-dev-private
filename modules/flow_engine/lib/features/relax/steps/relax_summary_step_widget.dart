import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_kind.dart';
import 'package:flow_engine/features/relax/steps/relax_time_field.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// Final step of the relax flow, doubling as its summary: the title collected
/// earlier is the headline, the three relaxation kinds are chips, and the
/// From/To pair stays editable. "Add Session" commits everything at once, which
/// is what finalizes the flow and triggers the submitter.
///
/// The chip selection is held in widget state rather than pushed into
/// [RelaxData] on tap: writing it eagerly would flip `isComplete` and submit
/// the flow mid-edit, and `copyWith`'s `?? this.x` idiom would make the choice
/// unchangeable afterwards.
class RelaxSummaryStepWidget extends StatefulWidget {
  const RelaxSummaryStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<RelaxSummaryStepWidget> createState() => _RelaxSummaryStepWidgetState();
}

class _RelaxSummaryStepWidgetState extends State<RelaxSummaryStepWidget> {
  late final TextEditingController _titleController;
  StreamSubscription<String>? _transcriptSub;

  RelaxKind? _selected;
  TimeOfDay? _from;
  TimeOfDay? _to;

  @override
  void initState() {
    super.initState();
    final data = widget.ctx.data;
    if (data is RelaxData) {
      _from = data.timeFrom;
      _to = data.timeTo;
      _selected = data.kind;
    }
    // Editable here: what voice heard on the first step is often close but not
    // exact, and this is the last screen before the session is created.
    _titleController = TextEditingController(
      text: (data is RelaxData ? data.title : null) ?? widget.ctx.config.question,
    )..addListener(_onTitleChanged);
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
  }

  @override
  void dispose() {
    _transcriptSub?.cancel();
    _titleController
      ..removeListener(_onTitleChanged)
      ..dispose();
    super.dispose();
  }

  // Keeps the CTA's enabled state in sync with the name field.
  void _onTitleChanged() {
    if (mounted) setState(() {});
  }

  // Voice path. A sentence naming one of the chips selects it (exact label
  // first, then a loose contains-match); anything else is taken as a correction
  // of the activity name. Either way it never submits — "Add Session" stays
  // the user's commit.
  void _handleTranscript(String transcript) {
    if (!mounted) return;
    final spoken = transcript.trim();
    if (spoken.isEmpty) return;
    final q = spoken.toLowerCase();

    RelaxKind? match;
    for (final kind in RelaxKind.values) {
      if (kind.label.toLowerCase() == q) {
        match = kind;
        break;
      }
    }
    if (match == null) {
      for (final kind in RelaxKind.values) {
        final label = kind.label.toLowerCase();
        if (q.contains(label) || label.contains(q)) {
          match = kind;
          break;
        }
      }
    }
    if (match != null) {
      setState(() => _selected = match);
      return;
    }
    _titleController.text = spoken;
  }

  Future<void> _pick({required bool isFrom}) async {
    final picked = await showTimeSheet(
      context,
      initialTime: isFrom ? _from : _to,
      title: isFrom ? 'From' : 'To',
      // Пустое поле: без явной прокрутки Save отдал бы «сейчас», и сессия
      // молча уезжала бы на текущее время вместо названного.
      requireExplicitPick: true,
    );
    if (picked == null) return;
    setState(() {
      if (isFrom) {
        _from = picked;
      } else {
        _to = picked;
      }
    });
  }

  bool get _canSubmit {
    final from = _from;
    final to = _to;
    return _selected != null &&
        _titleController.text.trim().isNotEmpty &&
        from != null &&
        to != null &&
        _minutes(from) < _minutes(to);
  }

  int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    widget.ctx.onSubmit(
      RelaxSessionSubmission(
        kind: _selected!,
        title: _titleController.text.trim(),
        timeFrom: _from!,
        timeTo: _to!,
      ),
      source: InputSource.keyboard,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Activity',
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody16.copyWith(
            color: colors.textColors.textGrey700,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          controller: _titleController,
          textAlign: TextAlign.center,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          style: textStyle.heading.cDSBHead36.copyWith(
            color: colors.textColors.textBrand900,
            fontSize: 30.sp,
          ),
          decoration: InputDecoration(
            hintText: 'Name the activity',
            hintStyle: textStyle.heading.cDSBHead36.copyWith(
              color: colors.textColors.textBlack.withValues(alpha: 0.2),
              fontSize: 30.sp,
            ),
            isCollapsed: true,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
        SizedBox(height: 24.h),
        _KindChips(
          selected: _selected,
          onSelect: (kind) => setState(() => _selected = kind),
        ),
        SizedBox(height: 24.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RelaxTimeField(
                label: 'From',
                value: _from?.format(context),
                onTap: () => _pick(isFrom: true),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: RelaxTimeField(
                label: 'To',
                value: _to?.format(context),
                onTap: () => _pick(isFrom: false),
              ),
            ),
          ],
        ),
        SizedBox(height: 28.h),
        PrimarySolidButton(
          onPressed: _canSubmit ? _submit : null,
          state: _canSubmit ? ButtonState.enabled : ButtonState.disabled,
          label: widget.ctx.config.ctaLabel,
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}

/// Pill chip mirroring `ActivitiesButton` on the leisure screen — replicated
/// because flow_engine can't depend on leisure_relaxation.
class _KindChips extends StatelessWidget {
  const _KindChips({
    required this.selected,
    required this.onSelect,
  });

  final RelaxKind? selected;
  final ValueChanged<RelaxKind> onSelect;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;

    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      alignment: WrapAlignment.center,
      children: [
        for (final kind in RelaxKind.values)
          GestureDetector(
            onTap: () => onSelect(kind),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              width: 150.w,
              height: 71.h,
              duration: _duration,
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: kind == selected ? colors.button.secondary50 : colors.bgColors.bgWhite,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(
                  color: kind == selected ? colors.button.secondary600 : colors.colorTransparent.transparent,
                ),
              ),
              child: Center(
                child: AnimatedDefaultTextStyle(
                  textAlign: TextAlign.center,
                  duration: _duration,
                  style: textStyle.sfMBody16.copyWith(
                    color: kind == selected ? colors.button.secondary600 : colors.textColors.textBrand900,
                  ),
                  child: Text(kind.label),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
