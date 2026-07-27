import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Labelled tap-to-pick time field used by both relax steps that carry a
/// From/To pair. Mirrors the picker field of the social time step, extracted
/// here so the time-range step and the summary step share one look.
class RelaxTimeField extends StatelessWidget {
  const RelaxTimeField({
    required this.label,
    required this.value,
    required this.onTap,
    this.hint = 'Tap Here..',
    super.key,
  });

  final String label;

  /// Already-formatted time, or null when nothing is picked yet.
  final String? value;

  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final hasValue = value != null;
    final radius = BorderRadius.circular(16.r);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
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
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Container(
              height: 58.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(
                  color: colors.containerColors.strokeSoftBorder,
                ),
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
                  SizedBox(width: 12.w),
                  Text(
                    value ?? hint,
                    style: textStyle.body.rBody14.copyWith(
                      color: hasValue
                          ? colors.textColors.textStaticBlack
                          : colors.textColors.textStaticBlack.withValues(alpha: 0.4),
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
