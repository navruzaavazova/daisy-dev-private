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
      onTap: onPressed,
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              title,
                              style: textStyle.body.cDSBBody14,
                            ),
                            Text(
                              subtitle,
                              style: textStyle.body.sfMBody14.copyWith(
                                fontSize: 12.sp,
                                color: textColor.textBrand900,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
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
    );
  }
}
