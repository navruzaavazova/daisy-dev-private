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
    this.enableShadow = false,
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
  final bool enableShadow;

  bool get _isDisabled =>
      state == ButtonState.disabled || isLoading || onPressed == null;

  bool get _isUnavailable =>
      state == ButtonState.disabled || onPressed == null;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final loadingColor =
        _textColorFrom(child) ?? color.textColors.textWhite;

    final effectiveBackground = _isUnavailable
        ? (disabledColor ?? buttonColor.withOpacity(0.45))
        : buttonColor;

    final effectiveBorderColor =
        _isUnavailable ? effectiveBackground : (borderColor ?? buttonColor);

    return Container(
      height: height,
      width: width,
      decoration: enableShadow
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              boxShadow: [
                BoxShadow(
                  color:
                      color.daisyWareframeColors.black.withValues(alpha: 0.25),
                  offset: const Offset(0, 4),
                  blurRadius: 40,
                  spreadRadius: 0,
                ),
              ],
            )
          : null,
      child: ElevatedButton(
        onPressed: _isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shadowColor: Colors.transparent,
          backgroundColor: effectiveBackground,
          disabledBackgroundColor: effectiveBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: effectiveBorderColor),
          ),
        ).copyWith(
          overlayColor: overlayColor != null
              ? WidgetStateProperty.all(overlayColor)
              : null,
        ),
        child: isLoading
            ? SizedBox(
                height: 20.h,
                width: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    loadingColor,
                  ),
                ),
              )
            : child,
      ),
    );
  }

  Color? _textColorFrom(Widget widget) {
    if (widget is Text) {
      return widget.style?.color;
    }

    if (widget is Center && widget.child != null) {
      return _textColorFrom(widget.child!);
    }

    return null;
  }
}
