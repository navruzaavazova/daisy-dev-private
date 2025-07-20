import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class PinputField extends StatelessWidget {
  const PinputField({
    super.key,
    required this.length,
    required this.otpController,
    required this.otpFocusNode,
    required this.textStyle,
    required this.bgColor,
    required this.borderRadius,
    this.width = 46,
    this.height = 44,
    this.onChanged,
    this.onCompleted,

  });
  final int length;
  final TextEditingController otpController;
  final FocusNode otpFocusNode;
  final double width;
  final double height;
  final TextStyle textStyle;
  final Color bgColor;
  final double borderRadius;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;

  @override
  Widget build(BuildContext context) {
    return Pinput(
      length: length,
      controller: otpController,
      focusNode: otpFocusNode,
      defaultPinTheme: PinTheme(
        width: width,
        height: height,
        textStyle: textStyle,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onChanged: onChanged,
      onCompleted: onCompleted,
    );
  }
}
