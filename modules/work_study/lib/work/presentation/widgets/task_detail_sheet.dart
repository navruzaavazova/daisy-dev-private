import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work/presentation/widgets/task_date_format.dart';

import '../../../localization/locale.dart';

enum TaskSheetOutcome { updated, deleted }

Future<TaskSheetOutcome?> showTaskDetailSheet(
  BuildContext context,
  TaskModel task,
) {
  final colors = context.themes.colors;
  return showModalBottomSheet<TaskSheetOutcome>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWeak50,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => BlocProvider<TaskDetailCubit>(
      create: (_) => GetIt.I<TaskDetailCubit>(param1: task),
      child: const _TaskDetailSheet(),
    ),
  );
}

class _TaskDetailSheet extends StatefulWidget {
  const _TaskDetailSheet();

  @override
  State<_TaskDetailSheet> createState() => _TaskDetailSheetState();
}

class _TaskDetailSheetState extends State<_TaskDetailSheet> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: context.read<TaskDetailCubit>().state.task.title,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TaskDetailCubit, TaskDetailState>(
      listenWhen: (prev, next) =>
          prev.view != next.view ||
          (prev.error != next.error && next.error != null),
      listener: (context, state) {
        if (state.view == TaskDetailView.deleted) {
          Navigator.of(context).pop(TaskSheetOutcome.deleted);
          return;
        }
        final error = state.error;
        if (error != null) context.showFailureSnackBar(error);
      },
      builder: (context, state) {
        return AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: KeyedSubtree(
                key: ValueKey(state.view),
                child: _viewFor(context, state),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _viewFor(BuildContext context, TaskDetailState state) {
    final cubit = context.read<TaskDetailCubit>();
    switch (state.view) {
      case TaskDetailView.edit:
        return _EditView(
          task: state.task,
          controller: _titleController,
          submitting: state.submitting,
          onBack: cubit.showDetail,
          onSubmit: (title, start, end, status) => cubit.submitUpdate(
            title,
            startTime: start,
            endTime: end,
            status: status,
          ),
        );
      case TaskDetailView.confirmDelete:
        return _ConfirmDeleteView(
          submitting: state.submitting,
          onCancel: cubit.showDetail,
          onConfirm: cubit.confirmDelete,
        );
      case TaskDetailView.updated:
        return _UpdatedView(
          task: state.task,
          onDone: () => Navigator.of(context).pop(TaskSheetOutcome.updated),
        );
      case TaskDetailView.detail:
      case TaskDetailView.deleted:
        return _DetailView(
          task: state.task,
          onEdit: cubit.showEdit,
          onDelete: cubit.showConfirmDelete,
          onClose: () => Navigator.of(context).pop(),
        );
    }
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({this.onBack, required this.onClose});

  final VoidCallback? onBack;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    final icons = Assets.icons;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onBack != null)
          _CircleIconButton(
            icon: Icon(Icons.arrow_back_ios_new),
            onTap: onBack!,
          ),
        if (onBack != null) SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locale.taskDetails,
                style: textStyle.heading.sbHead20.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                locale.youCanEditDelete,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        _CircleIconButton(
            icon: Padding(
              padding: const EdgeInsets.all(10.0),
              child: icons.workClose.svg(height: 44, width: 44),
            ),
            onTap: onClose,
            color: colors.bgColors.bgWhite),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton(
      {required this.icon,
      required this.onTap,
      this.buttonSize = const Size(44, 44),
      this.color,
      this.iconColor});

  final Widget icon;
  final VoidCallback onTap;
  final Size? buttonSize;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: buttonSize?.width.w,
        height: buttonSize?.height.h,
        decoration: BoxDecoration(
          color: color ?? colors.bgColors.bgWeak50,
          shape: BoxShape.circle,
        ),
        child: icon,
      ),
    );
  }
}

EdgeInsets _sheetPadding(BuildContext context) => EdgeInsets.only(
      left: 24.w,
      right: 24.w,
      top: 24.h,
      bottom: 24.h,
    );

/// Local-time "HH:mm – HH:mm" for a task, or null when it has no times or is a
/// whole-day block (legacy/fallback tasks span ~24h).
String? _taskTimeLabel(BuildContext context, TaskModel task) {
  final start = task.startTime;
  final end = task.endTime;
  if (start == null || end == null) return null;
  if (end.difference(start).inHours >= 23) return null;
  final localStart = TimeOfDay.fromDateTime(start.toLocal());
  final localEnd = TimeOfDay.fromDateTime(end.toLocal());
  return '${localStart.format(context)} – ${localEnd.format(context)}';
}

class _DetailView extends StatelessWidget {
  const _DetailView({
    required this.task,
    required this.onEdit,
    required this.onDelete,
    required this.onClose,
  });

  final TaskModel task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    final day = task.startTime ?? task.createdAt;
    final icons = Assets.icons;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SheetHeader(onClose: onClose),
          SizedBox(height: 24.h),
          Row(
            children: [
              Text(
                dayHeaderLabel(day),
                style: textStyle.body.sfRBody13.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
              if (_taskTimeLabel(context, task) case final label?) ...[
                SizedBox(width: 8.w),
                Icon(
                  Icons.access_time_rounded,
                  size: 14.r,
                  color: colors.textColors.textGrey700,
                ),
                SizedBox(width: 4.w),
                Text(
                  label,
                  style: textStyle.body.sfRBody13.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 10.h),
          CommonContainer(
            width: double.infinity,
            borderRadius: 20.r,
            borderColor: colors.button.bgSecondary,
            bgColor: colors.button.bgSub,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
              child: Text(
                task.title,
                style: textStyle.body.sfRBody14.copyWith(
                  color: colors.textColors.textGrey900,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              _CircleIconButton(
                color: colors.bgColors.bgWhite,
                icon: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: icons.icTrashBin.svg(width: 44, height: 44),
                ),
                onTap: onDelete,
                buttonSize: const Size(71, 71),
                iconColor: colors.textColors.textRed400,
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: PrimarySolidButton(
                  onPressed: onEdit,
                  label: locale.editTask,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfirmDeleteView extends StatelessWidget {
  const _ConfirmDeleteView({
    required this.submitting,
    required this.onCancel,
    required this.onConfirm,
  });

  final bool submitting;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SheetHeader(onBack: onCancel, onClose: onCancel),
          SizedBox(height: 24.h),
          Text(
            locale.deleteConfirmMessage,
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody16.copyWith(
              color: colors.textColors.textGrey900,
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: PrimarySolidButton(
                  onPressed: submitting ? null : onCancel,
                  backgroundColor: colors.button.bgSub,
                  textColor: colors.textColors.textGrey900,
                  label: locale.cancel,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: PrimarySolidButton(
                  onPressed: onConfirm,
                  isLoading: submitting,
                  backgroundColor: colors.textColors.textRed400,
                  label: locale.delete,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditView extends StatefulWidget {
  const _EditView({
    required this.task,
    required this.controller,
    required this.submitting,
    required this.onBack,
    required this.onSubmit,
  });

  final TaskModel task;
  final TextEditingController controller;
  final bool submitting;
  final VoidCallback onBack;
  final void Function(
    String title,
    DateTime? start,
    DateTime? end,
    String status,
  ) onSubmit;

  @override
  State<_EditView> createState() => _EditViewState();
}

// Backend task status values.
const _statusCompleted = 'completed';
const _statusInProgress = 'not_completed';

class _EditViewState extends State<_EditView> {
  TimeOfDay? _start;
  TimeOfDay? _end;
  late String _status;

  @override
  void initState() {
    super.initState();
    _status = widget.task.status;
    final s = widget.task.startTime;
    final e = widget.task.endTime;
    // Prefill only for real timed tasks — a whole-day block (~24h) stays empty.
    final wholeDay = s != null && e != null && e.difference(s).inHours >= 23;
    if (s != null && !wholeDay) _start = TimeOfDay.fromDateTime(s.toLocal());
    if (e != null && !wholeDay) _end = TimeOfDay.fromDateTime(e.toLocal());
  }

  int _min(TimeOfDay t) => t.hour * 60 + t.minute;

  /// Календарный день задачи, к которому привязано выбранное время.
  DateTime get _baseDay => (widget.task.startTime ?? widget.task.createdAt).toLocal();

  /// Разворачивает выбранную пару в конкретные моменты. Для ночной задачи
  /// конец уезжает на следующие сутки — раньше обе точки садились на один
  /// день, и «22:50 → 07:20» сохранялось с отрицательной длительностью.
  ({DateTime? start, DateTime? end}) get _resolvedTimes {
    final start = _start;
    final end = _end;
    if (start == null || end == null) {
      return (start: _combineSingle(start), end: _combineSingle(end));
    }
    final r = DayTimeRange.resolve(day: _baseDay, start: start, end: end);
    return (start: r.start, end: r.end);
  }

  /// Одиночное время, когда вторая точка не задана: переносить нечего.
  DateTime? _combineSingle(TimeOfDay? t) {
    if (t == null) return null;
    final base = _baseDay;
    return DateTime(base.year, base.month, base.day, t.hour, t.minute);
  }

  Future<void> _pickStart() async {
    final picked = await showTimeSheet(context,
        initialTime: _start ?? TimeOfDay.now(), title: 'Start time');
    if (picked != null && mounted) {
      setState(() {
        _start = picked;
        // Поправляем только полное совпадение: конец раньше начала теперь
        // означает ночную задачу, а не ошибку.
        if (_end != null && _min(_end!) == _min(picked)) {
          _end = TimeOfDay(hour: (picked.hour + 1) % 24, minute: picked.minute);
        }
      });
    }
  }

  Future<void> _pickEnd() async {
    final picked = await showTimeSheet(context,
        initialTime: _end ?? TimeOfDay.now(), title: 'End time');
    if (picked != null && mounted) setState(() => _end = picked);
  }

  bool get _timeValid =>
      _start == null && _end == null || (_start != null && _end != null && DayTimeRange.isValid(_start!, _end!));

  /// Задача переходит через полночь — валидно, но это надо показать.
  bool get _overnight => _start != null && _end != null && DayTimeRange.spansMidnight(_start!, _end!);

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: _sheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SheetHeader(onBack: widget.onBack, onClose: widget.onBack),
          SizedBox(height: 24.h),
          TextField(
            controller: widget.controller,
            minLines: 2,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            style: textStyle.body.sfRBody16.copyWith(
              color: colors.textColors.textGrey900,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              filled: true,
              fillColor: colors.button.bgSub,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: colors.button.bgGrey200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: colors.button.bgGrey200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(
                  color: colors.textColors.textBrand700,
                  width: 1.5,
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                child: _EditTimeField(
                  label: 'Start',
                  value: _start?.format(context),
                  onTap: _pickStart,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _EditTimeField(
                  label: 'End',
                  value: _end?.format(context),
                  onTap: _pickEnd,
                ),
              ),
            ],
          ),
          if (!_timeValid) ...[
            SizedBox(height: 8.h),
            Text(
              'Start and end time cannot be the same.',
              style: textStyle.body.sfRBody13.copyWith(
                color: colors.textColors.textRed400,
              ),
            ),
          ] else if (_overnight) ...[
            SizedBox(height: 8.h),
            Text(
              'Ends the next day',
              style: textStyle.body.sfRBody13.copyWith(
                color: colors.textColors.textGrey700,
              ),
            ),
          ],
          SizedBox(height: 20.h),
          Text(
            'Status',
            style: textStyle.body.sfRBody13.copyWith(
              color: colors.textColors.textGrey700,
            ),
          ),
          SizedBox(height: 8.h),
          // Lets the user revert an accidentally-completed task (e.g. a stray
          // swipe) back to in-progress, or mark it done from here.
          _StatusToggle(
            status: _status,
            onChanged: (value) => setState(() => _status = value),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(
            onPressed: _timeValid
                ? () {
                    final times = _resolvedTimes;
                    widget.onSubmit(
                      widget.controller.text,
                      times.start,
                      times.end,
                      _status,
                    );
                  }
                : null,
            isLoading: widget.submitting,
            label: locale.updateTask,
          ),
        ],
      ),
    );
  }
}

class _EditTimeField extends StatelessWidget {
  const _EditTimeField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String? value;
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
          style: textStyle.body.sfRBody13.copyWith(
            color: colors.textColors.textGrey700,
          ),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: 52.h,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            decoration: BoxDecoration(
              color: colors.button.bgSub,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: colors.button.bgGrey200),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 16.r,
                  color: colors.textColors.textBrand700,
                ),
                SizedBox(width: 8.w),
                Text(
                  value ?? 'Select',
                  style: textStyle.body.sfRBody14.copyWith(
                    color: value != null
                        ? colors.textColors.textGrey900
                        : colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _UpdatedView extends StatelessWidget {
  const _UpdatedView({required this.task, required this.onDone});

  final TaskModel task;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;

    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: 24.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: SuccessCheck(size: 75)),
          SizedBox(height: 20.h),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: locale.yourTaskUpdate,
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  text: '${locale.successfully} ',
                  style: textStyle.heading.cDRHead24.copyWith(
                    color: colors.textColors.textBrand700,
                  ),
                ),
                TextSpan(text: locale.done),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          PrimarySolidButton(onPressed: onDone, label: locale.goToWork),
        ],
      ),
    );
  }
}

/// Two-segment status control for the edit view. Lets the user flip a task
/// between in-progress and completed — the "undo an accidental swipe-complete"
/// affordance the detail sheet was missing.
class _StatusToggle extends StatelessWidget {
  const _StatusToggle({required this.status, required this.onChanged});

  final String status;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatusSegment(
            label: 'In progress',
            icon: Icons.timelapse_rounded,
            selected: status == _statusInProgress,
            onTap: () => onChanged(_statusInProgress),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _StatusSegment(
            label: 'Completed',
            icon: Icons.check_circle_rounded,
            selected: status == _statusCompleted,
            onTap: () => onChanged(_statusCompleted),
          ),
        ),
      ],
    );
  }
}

class _StatusSegment extends StatelessWidget {
  const _StatusSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final radius = BorderRadius.circular(14.r);
    final accent = colors.textColors.textBrand700;

    return Material(
      color: selected ? accent.withValues(alpha: 0.10) : colors.button.bgSub,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 48.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: selected ? accent : colors.button.bgGrey200,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16.r,
                color: selected ? accent : colors.textColors.textGrey700,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.body.mBody14.copyWith(
                    color: selected ? accent : colors.textColors.textGrey900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
