import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DashboardIndicatorButton extends StatelessWidget {
  const DashboardIndicatorButton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.height,
    required this.borderRadius,
    required this.icon,
    this.percent,
    this.comingSoon = false,
    this.comingSoonLabel,
  });

  final Widget child;
  final VoidCallback onPressed;
  final String title;
  final String subtitle;
  final Widget icon;
  final double? percent;
  final Color color;
  final double height;
  final double borderRadius;

  /// When true the button is a not-yet-available placeholder: tapping is
  /// disabled and the trailing slot shows a [comingSoonLabel] pill instead of
  /// [child].
  final bool comingSoon;
  final String? comingSoonLabel;

  double get _safePercent {
    final p = percent ?? 0;
    if (p < 0) return 0;
    if (p > 100) return 100;
    return p;
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = context.themes.colors.button;
    final textColor = context.themes.colors.textColors;
    final textStyle = context.themes.textStyles;
    return GestureDetector(
      // Block taps while the feature is still on the way.
      onTap: comingSoon ? null : onPressed,
      child: Opacity(
        opacity: comingSoon ? 0.55 : 1,
        child: LayoutBuilder(
        builder: (context, constraints) {
          final progressWidth = constraints.maxWidth * (_safePercent / 100);

          return Container(
            height: height,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              color: buttonColor.bgSecondary,
            ),
            child: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  width: progressWidth,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      stops: [0.0, 0.2, 1.0],
                      colors: [
                        Color(0xffD9D9D9).withValues(alpha: 0.4),
                        color.withValues(alpha: 0.3),
                        color,
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 23.w,
                  ),
                  child: Center(
                    child: Row(
                      spacing: 16.w,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        icon,
                        // Flexible so a long title/subtitle absorbs the slack and
                        // ellipsizes instead of pushing the row past its width
                        // (the old fixed Column + Spacer overflowed by ~1.5px).
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textStyle.body.cDSBBody14,
                              ),
                              Text(
                                subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textStyle.body.sfMBody14.copyWith(
                                  fontSize: 12.sp,
                                  color: textColor.textBrand900,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (comingSoon)
                          _ComingSoonPill(label: comingSoonLabel ?? 'Coming soon')
                        else
                          child,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        ),
      ),
    );
  }
}

/// Small rounded "Coming soon" badge shown in a dashboard button's trailing slot
/// when its feature isn't available yet.
class _ComingSoonPill extends StatelessWidget {
  const _ComingSoonPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Text(
        label,
        style: textStyle.body.sfMBody14.copyWith(
          fontSize: 11.sp,
          color: colors.textColors.textGrey700,
        ),
      ),
    );
  }
}
