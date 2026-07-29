import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PrimarySolidButton extends StatelessWidget {
  const PrimarySolidButton({
    required this.onPressed,
    this.label,
    this.child,
    this.height,
    this.width,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.isLoading = false,
    this.state = ButtonState.enabled,
    this.enableShadow = false,
    super.key,
  }) : assert(label != null || child != null, 'PrimarySolidButton requires either label or child');

  final VoidCallback? onPressed;
  final String? label;
  final Widget? child;

  final double? height;
  final double? width;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;

  final bool isLoading;
  final ButtonState state;
  final bool enableShadow;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final styles = context.themes.textStyles;

    final effectiveTextColor = textColor ?? colors.textColors.textWhite;
    final effectiveTextStyle = (textStyle ??
            styles.body.oRBody14.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 18.sp,
            ))
        .copyWith(color: effectiveTextColor);

    return CustomButton(
      onPressed: onPressed,
      borderRadius: borderRadius ?? 40.r,
      borderColor: colors.button.bgSecondary,
      buttonColor: colors.button.bgDark200,
      height: height ?? 71.h,
      width: width ?? double.infinity,
      isLoading: isLoading,
      state: state,
      enableShadow: enableShadow,
      child: child ?? Text(label!, style: effectiveTextStyle),
    );
  }
}
