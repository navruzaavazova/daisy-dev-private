import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.onPressed,
    required this.borderRadius,
    required this.buttonColor,
    required this.height,
    required this.width,
    required this.child,
    this.borderColor,
    this.disabledColor,
    this.overlayColor,
    this.isLoading = false,
    this.state = ButtonState.enabled,
    super.key,
  });
  final VoidCallback? onPressed;
  final ButtonState state;
  final Color buttonColor;
  final double borderRadius;
  final Color? borderColor;
  final Color? disabledColor;
  final Color? overlayColor;
  final double height;
  final double width;
  final Widget child;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed:
            state == ButtonState.disabled || isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: borderColor ?? buttonColor),
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.all(overlayColor),
        ),
        child: isLoading
            ? SizedBox(
                height: 20.h,
                width: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colors.button.bgSecondary,
                  ),
                ),
              )
            : child,
      ),
    );
  }
}
