import 'package:common_base/common_base.dart';
import 'package:finance/localization/localization.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';
import 'package:finance/money/presentation/bloc/finance_goals_cubit.dart';
import 'package:finance/money/presentation/widgets/money_widgets/finance_goal_edit_sheet.dart';
import 'package:finance/money/presentation/widgets/money_widgets/goal_progress_drag_bar.dart';
import 'package:flutter/material.dart';

/// The goal "handful" sheet: adjust saved amount (drag), modify (edit),
/// mark complete, or delete. All mutations go through [cubit], which refreshes
/// the dashboard list underneath. The sheet keeps a local copy of the goal so
/// its own UI updates immediately.
Future<void> showGoalDetailSheet(
  BuildContext context,
  GoalModel goal,
  FinanceGoalsCubit cubit,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.themes.colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => _FinanceGoalDetailSheet(goal: goal, cubit: cubit),
  );
}

class _FinanceGoalDetailSheet extends StatefulWidget {
  const _FinanceGoalDetailSheet({required this.goal, required this.cubit});

  final GoalModel goal;
  final FinanceGoalsCubit cubit;

  @override
  State<_FinanceGoalDetailSheet> createState() =>
      _FinanceGoalDetailSheetState();
}

class _FinanceGoalDetailSheetState extends State<_FinanceGoalDetailSheet> {
  late final String _title = widget.goal.title;
  late double _target = widget.goal.targetAmount;
  late final DateTime? _date = widget.goal.targetDate;

  // Live (drag) value vs the last value committed to the backend, so a drag
  // sends only the delta and can be reverted if the request fails.
  late double _current = widget.goal.currentAmount;
  late double _committed = widget.goal.currentAmount;

  bool _busy = false;

  String _money(double v) => '\$${v.round()}';

  String _formatDate(DateTime? d) {
    if (d == null) return '';
    return '${_weekday(d.weekday)} ${_month(d.month)} ${d.day}, ${d.year}';
  }


  Future<void> _edit() async {
    // The edit sheet commits its own changes (price + saved) and hands back the
    // committed values; we baseline it on `_committed` (backend truth) so its
    // deltas are correct even if the user was mid-drag here.
    final result = await showGoalEditSheet(
      context,
      GoalModel(
        id: widget.goal.id,
        title: _title,
        goalType: widget.goal.goalType,
        targetAmount: _target,
        currentAmount: _committed,
        isActive: widget.goal.isActive,
        targetDate: _date,
      ),
      widget.cubit,
    );
    if (result == null || !mounted) return;
    if (result.deleted) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _target = result.targetAmount;
      _current = result.savedAmount;
      _committed = result.savedAmount;
    });
  }

  // Persists the amount the user dragged to (the delta since the sheet opened),
  // then closes. This is the only place a progress change is committed.
  Future<void> _markComplete() async {
    final delta = _current - _committed;
    setState(() => _busy = true);
    final ok = delta.abs() < 0.5
        ? true
        : await widget.cubit.adjustProgress(widget.goal.id, delta);
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Navigator.of(context).pop();
    } else {
      _toast(context.appLocale.goalUpdateFailed);
    }
  }

  Future<void> _confirmDelete() async {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => CustomDialog(
        bgColor: color.bgColors.bgWhite,
        borderColor: color.button.bgSecondary,
        title: locale.deleteGoalTitle,
        titleStyle: textStyle.body.cDMBody16
            .copyWith(color: color.textColors.textBlack),
        subtitle: locale.deleteGoalMessage,
        subStyle: textStyle.body.sfRBody14
            .copyWith(color: color.textColors.textGrey700),
        leftText: locale.cancel,
        rightText: locale.delete,
        buttonBgColor: color.textColors.textRed400,
        leftButton: () => Navigator.of(dialogCtx).pop(false),
        rightButton: () => Navigator.of(dialogCtx).pop(true),
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    final ok = await widget.cubit.deleteGoal(widget.goal.id);
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      Navigator.of(context).pop();
    } else {
      _toast(context.appLocale.goalDeleteFailed);
    }
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final brand = color.textColors.textBrand700;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: icon + title/date + close.
          Row(
            children: [
              _IconBadge(icon: Icons.savings_outlined, color: brand),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle.body.cDSBBody18
                          .copyWith(color: color.textColors.textBlack),
                    ),
                    if (_date != null)
                      Text(
                        _formatDate(_date),
                        style: textStyle.body.cDMBody14.copyWith(
                          color: color.textColors.textGrey700,
                        ),
                      ),
                  ],
                ),
              ),
              _CircleButton(
                icon: Icons.close,
                onTap: () => Navigator.of(context).pop(),
                iconColor: color.textColors.textBlack,
                bgColor: color.containerColors.gray50,
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Text(
            locale.dragToSavePrompt,
            style: textStyle.body.cDMBody14
                .copyWith(color: color.textColors.textGrey700),
          ),
          SizedBox(height: 10.h),
          GoalProgressDragBar(
            current: _current,
            target: _target,
            // Dragging only updates the local value; nothing is persisted until
            // the user taps Mark Complete.
            onChanged: (v) => setState(() => _current = v),
            onChangeEnd: (_) {},
          ),
          SizedBox(height: 20.h),
          // Summary card with the Edit affordance.
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: color.containerColors.gray50,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              children: [
                _IconBadge(
                  icon: Icons.savings_outlined,
                  color: brand,
                  bgColor: color.bgColors.bgWhite,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyle.body.cDMBody14
                            .copyWith(color: color.textColors.textGrey700),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        locale.savedAmount(_money(_current), _money(_target)),
                        style: textStyle.body.cDSBBody14
                            .copyWith(color: color.textColors.textBlack),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _busy ? null : _edit,
                  child: Text(
                    locale.edit,
                    style: textStyle.body.cDMBody14.copyWith(color: brand),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          // Delete + Mark complete.
          Row(
            children: [
              _CircleButton(
                icon: Icons.delete_outline,
                onTap: _busy ? null : _confirmDelete,
                iconColor: color.textColors.textRed400,
                bgColor: color.containerColors.gray50,
                size: 56.w,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: PrimarySolidButton(
                  onPressed: _busy ? null : _markComplete,
                  isLoading: _busy,
                  label: locale.markComplete,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _weekday(int w) => const [
        'Mon',
        'Tue',
        'Wed',
        'Thu',
        'Fri',
        'Sat',
        'Sun',
      ][(w - 1) % 7];

  static String _month(int m) => const [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ][(m - 1) % 12];
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, required this.color, this.bgColor});

  final IconData icon;
  final Color color;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bgColor ?? color.withValues(alpha: 0.10),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 22.r, color: color),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.onTap,
    required this.iconColor,
    required this.bgColor,
    this.size,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color bgColor;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 40.w;
    return Material(
      color: bgColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: dimension,
          height: dimension,
          child: Icon(icon, size: 22.r, color: iconColor),
        ),
      ),
    );
  }
}
