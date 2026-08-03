import 'package:common_base/common_base.dart';
import 'package:finance/localization/localization.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';
import 'package:finance/money/presentation/bloc/finance_goals_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Result of the "Edit Item" sheet. [deleted] is true when the user removed the
/// goal; otherwise it carries the (already-committed) new values so the caller
/// can sync its display. `null` from [showGoalEditSheet] means the user
/// cancelled — nothing was committed.
class GoalEditResult {
  const GoalEditResult({
    required this.targetAmount,
    required this.savedAmount,
    this.deleted = false,
  });

  final double targetAmount;
  final double savedAmount;
  final bool deleted;
}

/// Opens the Edit Item sheet. Changes are committed through [cubit] only when
/// the user taps Confirm; back/close cancel. Resolves with the final values, or
/// `null` on cancel.
Future<GoalEditResult?> showGoalEditSheet(
  BuildContext context,
  GoalModel goal,
  FinanceGoalsCubit cubit,
) {
  return showModalBottomSheet<GoalEditResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.themes.colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => _FinanceGoalEditSheet(goal: goal, cubit: cubit),
  );
}

class _FinanceGoalEditSheet extends StatefulWidget {
  const _FinanceGoalEditSheet({required this.goal, required this.cubit});

  final GoalModel goal;
  final FinanceGoalsCubit cubit;

  @override
  State<_FinanceGoalEditSheet> createState() => _FinanceGoalEditSheetState();
}

class _FinanceGoalEditSheetState extends State<_FinanceGoalEditSheet> {
  late final TextEditingController _price = TextEditingController(
    text: widget.goal.targetAmount.round().toString(),
  );
  late final TextEditingController _saved = TextEditingController(
    text: widget.goal.currentAmount.round().toString(),
  );
  bool _busy = false;

  @override
  void dispose() {
    _price.dispose();
    _saved.dispose();
    super.dispose();
  }

  double get _target =>
      double.tryParse(_price.text.trim()) ?? widget.goal.targetAmount;

  double get _savedValue =>
      double.tryParse(_saved.text.trim()) ?? widget.goal.currentAmount;

  void _cancel() => Navigator.of(context).pop();

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Commits the price + saved-amount deltas (relative to the goal we opened
  /// with) and closes, handing the new values back to the detail sheet.
  Future<void> _confirm() async {
    final target = _target;
    final saved = _savedValue;
    final targetChanged = (target - widget.goal.targetAmount).abs() >= 0.5;
    final savedDelta = saved - widget.goal.currentAmount;

    setState(() => _busy = true);
    var ok = true;
    if (targetChanged) {
      ok = await widget.cubit.editGoal(widget.goal.id, targetAmount: target);
    }
    if (ok && savedDelta.abs() >= 0.5) {
      ok = await widget.cubit.adjustProgress(widget.goal.id, savedDelta);
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok) {
      _toast(context.appLocale.goalUpdateFailed);
      return;
    }
    Navigator.of(context).pop(
      GoalEditResult(targetAmount: target, savedAmount: saved),
    );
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
      Navigator.of(context).pop(
        const GoalEditResult(targetAmount: 0, savedAmount: 0, deleted: true),
      );
    } else {
      _toast(context.appLocale.goalDeleteFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 16.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: back + title/"Edit Item" + close. Both cancel.
          Row(
            children: [
              _Circle(
                icon: Icons.chevron_left,
                onTap: _busy ? null : _cancel,
                bgColor: color.containerColors.gray50,
                iconColor: color.textColors.textBlack,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.goal.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle.heading.cDSBHead36.copyWith(
                        fontSize: 20.sp,
                        color: color.textColors.textBlack,
                      ),
                    ),
                    Text(
                      locale.editItem,
                      style: textStyle.body.cDMBody14
                          .copyWith(color: color.textColors.textGrey700),
                    ),
                  ],
                ),
              ),
              _Circle(
                icon: Icons.close,
                onTap: _busy ? null : _cancel,
                bgColor: color.containerColors.gray50,
                iconColor: color.textColors.textBlack,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          // Card: editable target amount + editable saved-as-of-now.
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
            decoration: BoxDecoration(
              color: color.containerColors.gray50,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Column(
              children: [
                _EditRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: locale.targetAmount,
                  value: _AmountField(
                    controller: _price,
                    color: color.textColors.textInfo500,
                    autofocus: true,
                    onChanged: () => setState(() {}),
                  ),
                ),
                Divider(height: 28.h, color: color.button.bgGrey200),
                _EditRow(
                  icon: Icons.savings_outlined,
                  label: locale.savedAsOfNow,
                  value: _AmountField(
                    controller: _saved,
                    color: color.textColors.textBlack,
                    fontSize: 20.sp,
                    onChanged: () => setState(() {}),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          // Delete + Confirm.
          Row(
            children: [
              _Circle(
                onTap: _busy ? null : _confirmDelete,
                bgColor: color.containerColors.gray50,
                size: 56.w,
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Assets.icons.icTrashBin.svg(
                    width: 24.r,
                    height: 24.r,
                    colorFilter: ColorFilter.mode(
                      color.textColors.textRed400,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: CustomButton(
                  onPressed: _busy ? null : _confirm,
                  borderRadius: 40.r,
                  buttonColor: color.button.bgDark200,
                  height: 56.h,
                  width: double.infinity,
                  isLoading: _busy,
                  child: Text(
                    locale.confirm,
                    style: textStyle.body.cDMBody16.copyWith(
                      fontWeight: FontWeight.w500,
                      color: color.textColors.textWhite,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A `$`-prefixed inline numeric editor sharing the finance display face.
class _AmountField extends StatelessWidget {
  const _AmountField({
    required this.controller,
    required this.color,
    this.fontSize,
    this.autofocus = false,
    this.onChanged,
  });

  final TextEditingController controller;
  final Color color;
  final double? fontSize;
  final bool autofocus;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final style = context.themes.textStyles.heading.cDSBHead36.copyWith(
      fontSize: fontSize ?? 24.sp,
      color: color,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text('\$', style: style),
        SizedBox(width: 2.w),
        Flexible(
          child: TextField(
            controller: controller,
            autofocus: autofocus,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            cursorColor: color,
            style: style,
            decoration: const InputDecoration(
              isDense: true,
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (_) => onChanged?.call(),
          ),
        ),
      ],
    );
  }
}

class _EditRow extends StatelessWidget {
  const _EditRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48.w,
          height: 48.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.bgColors.bgWhite,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 24.r, color: color.textColors.textBlack),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textStyle.body.cDMBody14
                    .copyWith(color: color.textColors.textGrey700),
              ),
              SizedBox(height: 2.h),
              value,
            ],
          ),
        ),
      ],
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({
    required this.onTap,
    required this.bgColor,
    this.icon,
    this.iconColor,
    this.child,
    this.size,
  }) : assert(icon != null || child != null);

  final VoidCallback? onTap;
  final Color bgColor;
  final IconData? icon;
  final Color? iconColor;
  final Widget? child;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 44.w;
    return Material(
      color: bgColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: dimension,
          height: dimension,
          child: child ?? Icon(icon, size: 24.r, color: iconColor),
        ),
      ),
    );
  }
}
