import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/services/gpt_extractor_service.dart';
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

// Time step for the social flow. Two parallel entry points, mirroring the
// title step:
//   - Tap the field → opens the shared `showTimeSheet` wheel picker (the same
//     selector used on the Plan Meet-up screen's time field).
//   - Voice: the transcript is parsed into a TimeOfDay and the field is
//     prefilled so the user can review (and re-pick) before confirming.
// Either way the Continue CTA appears once a time is set and submits it.
class TimeStepWidget extends StatefulWidget {
  const TimeStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<TimeStepWidget> createState() => _TimeStepWidgetState();
}

class _TimeStepWidgetState extends State<TimeStepWidget>
    with StepSubmitBinding<TimeStepWidget> {
  TimeOfDay? _time;
  StreamSubscription<String>? _transcriptSub;

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => _time != null;

  @override
  void submitStep() => _submit();

  @override
  void initState() {
    super.initState();
    final data = widget.ctx.data;
    _time = data is MeetingData ? data.scheduledTime : null;
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
    initStepSubmit();
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _transcriptSub?.cancel();
    super.dispose();
  }

  Future<void> _handleTranscript(String transcript) async {
    final parsed = await GptExtractors.time(transcript);
    if (parsed != null && mounted) {
      setState(() => _time = parsed);
      syncStepSubmit();
    }
  }

  Future<void> _pick() async {
    final picked = await showTimeSheet(
      context,
      initialTime: _time,
      title: 'Time',
    );
    if (picked != null) {
      setState(() => _time = picked);
      syncStepSubmit();
    }
  }

  void _submit() {
    final time = _time;
    if (time == null) return;
    widget.ctx.onSubmit(time, source: InputSource.keyboard);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final time = _time;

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
        SizedBox(height: 24.h),
        Text(
          'Time',
          style: textStyle.heading.sbHead16.copyWith(
            color: color.textColors.textStaticBlack,
          ),
        ),
        SizedBox(height: 8.h),
        _PickerField(
          icon: Icons.access_time_rounded,
          value: time?.format(context),
          hint: 'Select time',
          onTap: _pick,
        ),
        // Submit is the host's shared confirm button (bottom bar), enabled once
        // a time is set — see [StepSubmitBinding].
      ],
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.icon,
    required this.value,
    required this.hint,
    required this.onTap,
  });

  final IconData icon;
  final String? value;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final hasValue = value != null;

    return Padding(
      padding: const EdgeInsets.only(bottom:13.0),
      child: Material(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            height: 58.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: colors.containerColors.strokeSoftBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 28.r,
                  height: 28.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.textColors.textBrand700.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    icon,
                    size: 16.r,
                    color: colors.textColors.textBrand700,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  value ?? hint,
                  style: textStyle.body.rBody14.copyWith(
                    color: hasValue
                        ? colors.textColors.textStaticBlack
                        : colors.textColors.textStaticBlack.withValues(alpha: 0.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
