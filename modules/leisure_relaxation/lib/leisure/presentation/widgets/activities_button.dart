import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivitiesButton extends StatelessWidget {
  const ActivitiesButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: _duration,
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 7.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.button.bgDark200
              : colors.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isSelected
                ? colors.colorTransparent.transparent
                : colors.containerColors.additionalColorLine,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: _duration,
          style: textStyle.sfMBody16.copyWith(
            color: isSelected
                ? colors.textColors.textWhite
                : colors.textColors.textStrong950,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
