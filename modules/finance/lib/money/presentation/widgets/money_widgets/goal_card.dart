import 'package:common_base/common_base.dart';
import 'package:finance/localization/localization.dart';
import 'package:finance/money/domain/models/goals_models/goal_model.dart';
import 'package:flutter/material.dart';

/// A single row in the "Fin Goals" list: a tinted icon, the goal title with its
/// saved/target amounts, and either the completion percentage (with a chevron)
/// or a "Completed" pill.
class GoalCard extends StatelessWidget {
  const GoalCard({required this.goal, this.onTap, super.key});

  final GoalModel goal;
  final VoidCallback? onTap;

  String _money(double v) {
    final whole = v == v.roundToDouble();
    return '\$${whole ? v.toStringAsFixed(0) : v.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final completed = goal.isCompleted;

    // Flat light-grey surface on the white page — no shadow. The card is the
    // tinted element, the page stays white (gray50 = #F7F7F7).
    final surface = color.containerColors.gray50;
    return CommonContainer(
      width: double.infinity,
      borderRadius: 20.r,
      borderColor: surface,
      bgColor: surface,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color:
                        color.textColors.textBrand700.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  // The API carries no per-goal icon, so every goal uses the
                  // same savings glyph. Swap for a real icon once the API
                  // provides one.
                  child: Icon(
                    Icons.savings_outlined,
                    size: 20.r,
                    color: color.textColors.textBrand700,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        // Rounded display family (cD*), soft grey, small.
                        style: textStyle.body.cDMBody14.copyWith(
                          color: color.textColors.textGrey700,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        locale.savedAmount(
                          _money(goal.currentAmount),
                          _money(goal.targetAmount),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        // The figure — near-black but not heavy.
                        style: textStyle.body.cDMBody14.copyWith(
                          color: color.textColors.textBlack,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                if (completed)
                  Text(
                    locale.completed,
                    style: textStyle.body.cDMBody14.copyWith(
                      color: const Color(0xFF35C759),
                    ),
                  )
                else
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${(goal.fraction * 100).round()}%',
                        style: textStyle.body.cDMBody14.copyWith(
                          color:
                              color.textColors.textBlack.withValues(alpha: 0.5),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.chevron_right,
                        size: 18.r,
                        color:
                            color.textColors.textBlack.withValues(alpha: 0.4),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
