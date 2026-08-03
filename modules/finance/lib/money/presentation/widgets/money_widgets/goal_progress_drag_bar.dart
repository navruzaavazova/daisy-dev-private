import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// The "How much did you saved? Drag me" control: a split pill where the green
/// fill is the saved amount and the pale remainder runs to the target. Dragging
/// anywhere along the bar sets the saved amount between 0 and [target].
///
/// Stateless by design — the parent owns the live value and rebuilds on
/// [onChanged] (fired continuously while dragging); [onChangeEnd] fires once on
/// release so the caller can commit the delta to the backend.
class GoalProgressDragBar extends StatelessWidget {
  const GoalProgressDragBar({
    required this.current,
    required this.target,
    required this.onChanged,
    required this.onChangeEnd,
    super.key,
  });

  final double current;
  final double target;
  final ValueChanged<double> onChanged;
  final ValueChanged<double> onChangeEnd;

  static const _green = Color(0xFF35C759);

  String _money(double v) => '\$${v.round()}';

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final fraction = target <= 0 ? 0.0 : (current / target).clamp(0.0, 1.0);
    final height = 56.h;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        double amountFor(double dx) =>
            (dx / width).clamp(0.0, 1.0) * target;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: (d) => onChanged(amountFor(d.localPosition.dx)),
          onHorizontalDragEnd: (_) => onChangeEnd(current),
          onTapDown: (d) => onChanged(amountFor(d.localPosition.dx)),
          onTapUp: (_) => onChangeEnd(current),
          child: SizedBox(
            height: height,
            width: double.infinity,
            child: Stack(
              children: [
                // Track (pale remainder) with the green fill running from the
                // left to `fraction` of the width.
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(height / 2),
                    child: ColoredBox(
                      color: _green.withValues(alpha: 0.22),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: fraction,
                          heightFactor: 1,
                          child: const ColoredBox(color: _green),
                        ),
                      ),
                    ),
                  ),
                ),
                // Saved amount, sitting on the green fill.
                Positioned.fill(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _money(current),
                        style: textStyle.body.cDSBBody18.copyWith(
                          color: context.themes.colors.textColors.textBlack,
                        ),
                      ),
                    ),
                  ),
                ),
                // Target amount on the pale remainder.
                Positioned.fill(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        _money(target),
                        style: textStyle.body.cDSBBody18.copyWith(
                          color: context.themes.colors.textColors.textBlack,
                        ),
                      ),
                    ),
                  ),
                ),
                // Drag handle at the divider.
                Positioned(
                  left: (fraction * width - 3).clamp(0.0, width - 6),
                  top: height * 0.28,
                  bottom: height * 0.28,
                  child: Container(
                    width: 6.w,
                    decoration: BoxDecoration(
                      color: context.themes.colors.textColors.textWhite,
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
