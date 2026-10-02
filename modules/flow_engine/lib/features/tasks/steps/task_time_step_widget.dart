import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/services/gpt_extractor_service.dart';
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// Collects the task's start and end time. Opens pre-filled with a sensible
/// default (next full hour → +1h) so the user can accept in one tap or adjust
/// either field via the shared wheel picker. Submits a [TimeRange]; the flow's
/// validation guarantees end is after start.
class TaskTimeStepWidget extends StatefulWidget {
  const TaskTimeStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<TaskTimeStepWidget> createState() => _TaskTimeStepWidgetState();
}

class _TaskTimeStepWidgetState extends State<TaskTimeStepWidget> with StepSubmitBinding<TaskTimeStepWidget> {
  late TimeOfDay _start;
  late TimeOfDay _end;
  StreamSubscription<String>? _transcriptSub;

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  bool get canStepSubmit => DayTimeRange.isValid(_start, _end);

  @override
  void submitStep() => widget.ctx.onSubmit(TimeRange(from: _start, to: _end), source: InputSource.keyboard);

  @override
  void initState() {
    super.initState();
    final data = widget.ctx.data;
    if (data is TaskData && data.startTime != null && data.endTime != null) {
      _start = data.startTime!;
      _end = data.endTime!;
    } else {
      _start = _defaultStart();
      _end = _endAfter(_start);
    }
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
    initStepSubmit();
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _transcriptSub?.cancel();
    super.dispose();
  }

  int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  /// «8h 30m» — длительность помогает отличить ночную смену от опечатки.
  static String _durationLabel(TimeOfDay start, TimeOfDay end) {
    final d = DayTimeRange.durationOf(start, end);
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    if (h > 0 && m > 0) return '${h}h ${m}m';
    return h > 0 ? '${h}h' : '${m}m';
  }

  TimeOfDay _defaultStart() {
    final now = DateTime.now();
    final hour = now.minute == 0 ? now.hour : now.hour + 1;
    // Stay on the same day — a task's start/end share one calendar date, so the
    // start must never roll over to 00:00 of the next day (that would read as
    // "before" itself). The last valid start slot is 23:00 (paired with 23:59).
    return TimeOfDay(hour: hour.clamp(0, 23), minute: 0);
  }

  /// One hour after [start], but capped at 23:59 so the block never crosses
  /// midnight (tasks are same-day). e.g. 23:00 → 23:59, not 00:00.
  TimeOfDay _endAfter(TimeOfDay start) {
    final end = _minutes(start) + 60;
    if (end >= 24 * 60) return const TimeOfDay(hour: 23, minute: 59);
    return TimeOfDay(hour: end ~/ 60, minute: end % 60);
  }

  Future<void> _handleTranscript(String transcript) async {
    final parsed = await GptExtractors.timeRange(transcript);
    if (parsed != null && mounted) {
      setState(() {
        _start = parsed.from;
        _end = parsed.to;
      });
      syncStepSubmit();
    }
  }

  Future<void> _pickStart() async {
    final picked = await showTimeSheet(context, initialTime: _start, title: 'Start time');
    if (picked != null && mounted) {
      setState(() {
        _start = picked;
        // Конец больше не «подтягивается» вперёд: 22:50 → 07:20 — это ночная
        // задача, а не ошибка. Поправляем только совпадение начала и конца,
        // потому что интервал нулевой длины не описывает ничего.
        if (_minutes(_end) == _minutes(_start)) _end = _endAfter(_start);
      });
      syncStepSubmit();
    }
  }

  Future<void> _pickEnd() async {
    final picked = await showTimeSheet(context, initialTime: _end, title: 'End time');
    if (picked != null && mounted) {
      setState(() => _end = picked);
      syncStepSubmit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final endInvalid = !DayTimeRange.isValid(_start, _end);
    // Ночная задача — валидна, но пользователю надо показать, что мы поняли
    // именно её: иначе «22:50 → 07:20» неотличимо от опечатки.
    final overnight = !endInvalid && DayTimeRange.spansMidnight(_start, _end);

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
        Row(
          children: [
            Expanded(
              child: _TaskTimeField(
                label: 'Start',
                value: _start.format(context),
                onTap: _pickStart,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _TaskTimeField(
                label: 'End',
                value: _end.format(context),
                onTap: _pickEnd,
              ),
            ),
          ],
        ),
        if (endInvalid) ...[
          SizedBox(height: 8.h),
          Text(
            'Start and end time cannot be the same.',
            style: textStyle.body.rBody12.copyWith(
              color: color.textColors.textRed400,
            ),
          ),
        ] else if (overnight) ...[
          SizedBox(height: 8.h),
          Text(
            'Ends the next day · ${_durationLabel(_start, _end)}',
            style: textStyle.body.rBody12.copyWith(
              color: color.textColors.textGrey700,
            ),
          ),
        ],
        SizedBox(
          height: 16,
        ),
      ],
    );
  }
}

class _TaskTimeField extends StatelessWidget {
  const _TaskTimeField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textStyle.heading.sbHead16.copyWith(
            color: colors.textColors.textStaticBlack,
          ),
        ),
        SizedBox(height: 8.h),
        Material(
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
                      Icons.access_time_rounded,
                      size: 16.r,
                      color: colors.textColors.textBrand700,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle.body.rBody14.copyWith(
                        color: colors.textColors.textStaticBlack,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
