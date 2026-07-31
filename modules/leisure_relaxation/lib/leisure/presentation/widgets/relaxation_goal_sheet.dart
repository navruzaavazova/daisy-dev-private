import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Шит цели отдыха.
///
/// Цель всегда суммарная ([RelaxationGoalKind.overall]) — на экране показываются
/// только недельный прогресс и дневная подложка столбиков, для остальных
/// комбинаций `kind` пока нет места.
///
/// Возвращает `true`, если цель сохранена или удалена — вызывающий экран по
/// этому сигналу перезапрашивает dashboard.
Future<bool?> showRelaxationGoalSheet(
  BuildContext context, {
  RelaxationGoalProgressModel? dayGoal,
  RelaxationGoalProgressModel? weekGoal,
}) {
  final bloc = context.read<RelaxationGoalBloc>();
  final colors = context.themes.colors;

  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => BlocProvider<RelaxationGoalBloc>.value(
      value: bloc,
      child: _RelaxationGoalSheet(dayGoal: dayGoal, weekGoal: weekGoal),
    ),
  );
}

class _RelaxationGoalSheet extends StatefulWidget {
  const _RelaxationGoalSheet({this.dayGoal, this.weekGoal});

  final RelaxationGoalProgressModel? dayGoal;
  final RelaxationGoalProgressModel? weekGoal;

  @override
  State<_RelaxationGoalSheet> createState() => _RelaxationGoalSheetState();
}

class _RelaxationGoalSheetState extends State<_RelaxationGoalSheet> {
  /// Дневная и недельная — единственные периоды, чей прогресс виден на экране.
  static const _periods = [RelaxationPeriod.week, RelaxationPeriod.day];

  late final TextEditingController _targetController;
  RelaxationPeriod _period = RelaxationPeriod.week;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _targetController = TextEditingController(text: _targetTextFor(_period));

    // Прошлый результат не должен закрыть шит сразу после открытия.
    context.read<RelaxationGoalBloc>().add(const ResetRelaxationGoalEvent());
  }

  @override
  void dispose() {
    _targetController.dispose();
    super.dispose();
  }

  RelaxationGoalProgressModel? _goalFor(RelaxationPeriod period) =>
      period == RelaxationPeriod.day ? widget.dayGoal : widget.weekGoal;

  String _targetTextFor(RelaxationPeriod period) {
    final minutes = _goalFor(period)?.targetMinutes;
    return minutes == null || minutes == 0 ? '' : '$minutes';
  }

  void _onPeriodChanged(RelaxationPeriod period) {
    if (_period == period) return;
    setState(() {
      _period = period;
      // У каждого периода своя цель — подставляем её значение, иначе юзер
      // отредактирует недельную цифру и сохранит её как дневную.
      _targetController.text = _targetTextFor(period);
      _validationError = null;
    });
  }

  void _save() {
    final locale = context.appLocale;
    final target = int.tryParse(_targetController.text.trim()) ?? 0;

    // Бэк требует target_minutes > 0 — проверяем локально, чтобы не гонять
    // заведомо невалидный запрос.
    if (target <= 0) {
      setState(() => _validationError = locale.goalTargetRequired);
      return;
    }

    setState(() => _validationError = null);
    context.read<RelaxationGoalBloc>().add(
          SaveRelaxationGoalEvent(
            id: _goalFor(_period)?.id,
            kind: RelaxationGoalKind.overall,
            period: _period,
            targetMinutes: target,
          ),
        );
  }

  void _delete() {
    final id = _goalFor(_period)?.id;
    if (id == null) return;
    context.read<RelaxationGoalBloc>().add(DeleteRelaxationGoalEvent(id));
  }

  // L10n type is intentionally omitted: the name is exported by both
  // common_base and leisure_relaxation, so spelling it out is ambiguous
  String _labelOf(BuildContext context, RelaxationPeriod period) {
    final locale = context.appLocale;
    return switch (period) {
      RelaxationPeriod.day => locale.periodDay,
      RelaxationPeriod.week => locale.periodWeek,
      RelaxationPeriod.month => locale.month,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = context.appLocale;
    final existingGoal = _goalFor(_period);

    return BlocConsumer<RelaxationGoalBloc, RelaxationGoalState>(
      listener: (context, state) {
        if (state.status.isSuccess) Navigator.of(context).pop(true);
      },
      builder: (context, state) {
        final error = _validationError ?? (state.status.isError ? state.message : null);
        final isLoading = state.status.isLoading;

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
                        locale.relaxationGoal,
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
                  Text(
                    locale.period,
                    style: textStyles.body.sfRBody14.copyWith(
                      color: colors.textColors.textGray600,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    spacing: 10.w,
                    children: [
                      for (final period in _periods)
                        ActivitiesButton(
                          label: _labelOf(context, period),
                          isSelected: _period == period,
                          onTap: () => _onPeriodChanged(period),
                        ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  CustomInputField(
                    controller: _targetController,
                    label: locale.targetMinutes,
                    hintText: locale.targetMinutes,
                    keyboardType: TextInputType.number,
                    inputFormatters: [Formatter.digitsOnly],
                    bgColor: colors.bgColors.bgWhite,
                    textStyle: textStyles.body.sfRBody16,
                    defaultBorderColor: colors.containerColors.additionalColorLine,
                    cursorColor: colors.textColors.textDark200,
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
                  Row(
                    spacing: 12.w,
                    children: [
                      if (existingGoal != null)
                        Expanded(
                          child: CustomButton(
                            onPressed: isLoading ? null : _delete,
                            width: double.infinity,
                            height: 56.h,
                            borderRadius: 100.r,
                            buttonColor: colors.bgColors.bgWeak50,
                            child: Text(
                              locale.delete,
                              style: textStyles.body.sfMBody16.copyWith(
                                color: colors.textColors.textRed400,
                              ),
                            ),
                          ),
                        ),
                      Expanded(
                        child: PrimarySolidButton(
                          label: locale.save,
                          isLoading: isLoading,
                          onPressed: isLoading ? null : _save,
                        ),
                      ),
                    ],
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
