import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GlowingButton extends StatelessWidget {
  const GlowingButton({
    required this.child,
    required this.onPressed,
    required this.buttonColor,
    required this.height,
    required this.width,
    required this.borderRadius,
    this.glowColor,
    this.enableGlow = true,
    this.isLoading = false,
    this.state = ButtonState.enabled,
    super.key,
  });

  final Widget child;
  final VoidCallback? onPressed;

  final Color buttonColor;
  final Color? glowColor;

  final double height;
  final double width;
  final double borderRadius;

  final bool enableGlow;
  final bool isLoading;
  final ButtonState state;

  bool get _isDisabled =>
      state == ButtonState.disabled || isLoading || onPressed == null;

  @override
  Widget build(BuildContext context) {
    final effectiveGlowColor =
        glowColor ?? Colors.white.withOpacity(0.35);

    return Container(
      height: height,
      width: width,
      decoration: enableGlow
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: [
                /// Внешний glow
                BoxShadow(
                  color: effectiveGlowColor.withOpacity(
                    _isDisabled ? 0.05 : 0.25,
                  ),
                  blurRadius: 30,
                  spreadRadius: 1,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: effectiveGlowColor.withOpacity(
                  _isDisabled ? 0.05 : 0.4,
                ),
                width: 2,
              ),
            )
          : null,
      child: CustomButton(
        onPressed: onPressed,
        buttonColor: buttonColor,
        borderRadius: borderRadius,
        height: height,
        width: width,
        isLoading: isLoading,
        state: state,
        enableShadow: false,
        child: child,
      ),
    );
  }
}