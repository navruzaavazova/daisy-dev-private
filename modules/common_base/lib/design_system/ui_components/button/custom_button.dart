import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    this.state = ButtonState.enabled,
    required this.borderRadius,
    required this.buttonColor,
    this.borderColor,
    this.disabledColor,
    this.overlayColor,
    required this.height,
    required this.width,
    required this.child,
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

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: state == ButtonState.disabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(color: borderColor ?? buttonColor),
          ),
        ).copyWith(overlayColor: MaterialStateProperty.all(overlayColor)),
        child: child,
      ),
    );
  }
}
