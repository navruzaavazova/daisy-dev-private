import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Шит редактирования сессии отдыха.
///
/// Возвращает `true`, если PATCH прошёл — вызывающий экран по этому сигналу
/// перезапрашивает список.
Future<bool?> showEditSessionSheet(
  BuildContext context,
  RelaxationSessionModel session,
) {
  final bloc = context.read<EditRelaxationSessionBloc>();
  final colors = context.themes.colors;

  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => BlocProvider<EditRelaxationSessionBloc>.value(
      value: bloc,
      child: _EditSessionSheet(session: session),
    ),
  );
}

class _EditSessionSheet extends StatefulWidget {
  const _EditSessionSheet({required this.session});

  final RelaxationSessionModel session;

  @override
  State<_EditSessionSheet> createState() => _EditSessionSheetState();
}

class _EditSessionSheetState extends State<_EditSessionSheet> {
  late final TextEditingController _titleController;
  late RelaxationKind _kind;
  late DateTime _start;
  late DateTime _end;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    final session = widget.session;
    _titleController = TextEditingController(text: session.title ?? '');
    _kind = session.kind;
    // Бэк отдаёт UTC — редактируем в локальной зоне пользователя.
    _start = (session.startTime ?? DateTime.now()).toLocal();
    _end = (session.endTime ?? _start.add(const Duration(minutes: 30))).toLocal();

    // Прошлый результат не должен закрыть шит сразу после открытия.
    context.read<EditRelaxationSessionBloc>().add(const ResetEditRelaxationSessionEvent());
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickTime({required bool isStart}) async {
    final locale = context.appLocale;
    final current = isStart ? _start : _end;

    final picked = await showTimeSheet(
      context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
      title: isStart ? locale.startTime : locale.endTime,
    );
    if (picked == null) return;

    setState(() {
      final updated = DateTime(
        current.year,
        current.month,
        current.day,
        picked.hour,
        picked.minute,
      );
      if (isStart) {
        _start = updated;
      } else {
        _end = updated;
      }
      _validationError = null;
    });
  }

  void _save() {
    final locale = context.appLocale;

    // Проверяем локально, чтобы не гонять заведомо невалидный запрос.
    if (!_end.isAfter(_start)) {
      setState(() => _validationError = locale.endAfterStart);
      return;
    }

    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _validationError = locale.sessionTitleRequired);
      return;
    }

    setState(() => _validationError = null);
    context.read<EditRelaxationSessionBloc>().add(
          PatchRelaxationSessionEvent(
            id: widget.session.id,
            title: title,
            kind: _kind,
            startTime: _start,
            endTime: _end,
          ),
        );
  }

  // L10n type is intentionally omitted: the name is exported by both
  // common_base and leisure_relaxation, so spelling it out is ambiguous
  String _labelOf(BuildContext context, RelaxationKind kind) {
    final locale = context.appLocale;
    return switch (kind) {
      RelaxationKind.active => locale.active,
      RelaxationKind.passive => locale.passive,
      RelaxationKind.hobby => locale.hobby,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = context.appLocale;

    return BlocConsumer<EditRelaxationSessionBloc, EditRelaxationSessionState>(
      listener: (context, state) {
        if (state.status.isSuccess) Navigator.of(context).pop(true);
      },
      builder: (context, state) {
        // Сообщение с бэка объясняет причину точнее (например, пересечение
        // сессий), поэтому показываем его прямо в шите.
        final error = _validationError ?? (state.status.isError ? state.message : null);

        return AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        locale.editSession,
                        style: textStyles.body.cDSBBody24.copyWith(
                          color: colors.textColors.textStaticBlack,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 36.r,
                          height: 36.r,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.bgColors.bgWeak50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            size: 18.sp,
                            color: colors.textColors.textGrey700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CustomInputField(
                    controller: _titleController,
                    label: locale.sessionTitle,
                    hintText: locale.sessionTitle,
                    bgColor: colors.bgColors.bgWhite,
                    textStyle: textStyles.body.sfRBody16,
                    defaultBorderColor: colors.containerColors.additionalColorLine,
                    cursorColor: colors.textColors.textDark200,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    locale.kind,
                    style: textStyles.body.sfRBody14.copyWith(
                      color: colors.textColors.textGray600,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    spacing: 10.w,
                    children: [
                      for (final kind in RelaxationKind.values)
                        ActivitiesButton(
                          label: _labelOf(context, kind),
                          isSelected: _kind == kind,
                          onTap: () => setState(() => _kind = kind),
                        ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    spacing: 12.w,
                    children: [
                      Expanded(
                        child: _TimeTile(
                          label: locale.startTime,
                          value: Formatter.hMmA.format(_start),
                          onTap: () => _pickTime(isStart: true),
                        ),
                      ),
                      Expanded(
                        child: _TimeTile(
                          label: locale.endTime,
                          value: Formatter.hMmA.format(_end),
                          onTap: () => _pickTime(isStart: false),
                        ),
                      ),
                    ],
                  ),
                  if (error != null) ...[
                    SizedBox(height: 12.h),
                    Text(
                      error,
                      style: textStyles.body.sfRBody14.copyWith(
                        color: colors.textColors.textRed400,
                      ),
                    ),
                  ],
                  SizedBox(height: 24.h),
                  PrimarySolidButton(
                    label: locale.save,
                    isLoading: state.status.isLoading,
                    onPressed: state.status.isLoading ? null : _save,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TimeTile extends StatelessWidget {
  const _TimeTile({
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
    final textStyles = context.themes.textStyles;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        width: double.infinity,
        borderRadius: 16.r,
        bgColor: colors.bgColors.bgWeak50,
        borderColor: colors.containerColors.additionalColorLine,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4.h,
            children: [
              Text(
                label,
                style: textStyles.body.sfRBody12.copyWith(
                  color: colors.textColors.textGray600,
                ),
              ),
              Text(
                value,
                style: textStyles.body.sfMBody16.copyWith(
                  color: colors.textColors.textDark200,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
