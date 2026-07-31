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
    final icon = Assets.icons;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: textStyle.body.sfRBody14.copyWith(
            color: colors.textColors.textStrong950,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: onTap,
          child: CommonContainer(
            borderRadius: 10.sp,
            height: 50.h,
            borderColor: colors.button.strokeSoft200,
            bgColor: colors.inputField.bgActive,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 15.0,
              ),
              child: Row(
                children: [
                  icon.timeAi.svg(
                    width: 17.r,
                    height: 17.r,
                    color: colors.textColors.textGray600,
                  ),
                  SizedBox(width: 14.w),
                  Text(
                    value ?? hint,
                    style: textStyle.body.sfRBody14.copyWith(
                      color:
                          hasValue ? colors.textColors.textGrey900 : colors.textColors.textSoft400,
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
