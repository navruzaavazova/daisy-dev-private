import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/steps/relax_time_field.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/services/gpt_extractor_service.dart';
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// From/To step of the relax flow. Two entry points, like the other steps:
///   - Tap a field → the shared `showTimeSheet` wheel picker.
///   - Voice: the transcript is parsed into a range and both fields prefill so
///     the user can review before continuing.
///
/// The CTA lives in the body (disabled until the range is valid) rather than
/// binding the host's shared confirm button — the design puts a full-width
/// Continue here, and binding both would render two commit affordances.
class TimeRangeStepWidget extends StatefulWidget {
  const TimeRangeStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<TimeRangeStepWidget> createState() => _TimeRangeStepWidgetState();
}

class _TimeRangeStepWidgetState extends State<TimeRangeStepWidget> {
  TimeOfDay? _from;
  TimeOfDay? _to;
  StreamSubscription<String>? _transcriptSub;

  @override
  void initState() {
    super.initState();
    // Seeded from the flow data: a required step is re-shown when the user
    // walks back and forward again, and the already-picked range must survive.
    final data = widget.ctx.data;
    if (data is RelaxData) {
      _from = data.timeFrom;
      _to = data.timeTo;
    }
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
  }

  @override
  void dispose() {
    _transcriptSub?.cancel();
    super.dispose();
  }

  Future<void> _handleTranscript(String transcript) async {
    final parsed = await GptExtractors.timeRange(transcript);
    if (parsed != null && mounted) {
      setState(() {
        _from = parsed.from;
        _to = parsed.to;
      });
    }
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
    return from != null && to != null && _minutes(from) < _minutes(to);
  }

  int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  void _submit() {
    if (!_canSubmit) return;
    widget.ctx.onSubmit(
      TimeRange(from: _from!, to: _to!),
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
          widget.ctx.config.question,
          textAlign: TextAlign.center,
          style: textStyle.heading.cDSBHead36.copyWith(
            color: colors.textColors.textBrand900,
            fontSize: 30.sp,
          ),
        ),
        SizedBox(height: 28.h),
        RelaxTimeField(
          label: 'From',
          value: _from?.format(context),
          onTap: () => _pick(isFrom: true),
        ),
        SizedBox(height: 16.h),
        RelaxTimeField(
          label: 'To',
          value: _to?.format(context),
          onTap: () => _pick(isFrom: false),
        ),
        SizedBox(height: 32.h),
        PrimarySolidButton(
          onPressed: _canSubmit ? _submit : null,
          state: _canSubmit ? ButtonState.enabled : ButtonState.disabled,
          label: widget.ctx.config.ctaLabel,
        ),
      ],
    );
  }
}
