import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({
    super.key,
    required this.hintText,
    this.controller,
    this.icon,
    this.borderRadius = 28,
    this.bgColor = DaisyThemeColors.white,
    required this.hintTextStyle,
    required this.textStyle,
    this.defaultBorderColor = DaisyThemeColors.greyScale300,
    this.verticalPadding = 10,
    this.horizontalPadding = 16,
    this.height = 40,
    this.width = double.infinity,
    this.obscureText = false,
    this.validationState = ValidationState.normal,
  });

  final String hintText;
  final TextEditingController? controller;
  final Widget? icon;

  final double borderRadius;
  final Color bgColor;
  final TextStyle hintTextStyle;
  final TextStyle textStyle;
  final Color defaultBorderColor;
  final double verticalPadding;
  final double horizontalPadding;
  final double height;
  final double? width;
  final bool obscureText;
  final ValidationState validationState;

  Color _getBorderColor(BuildContext context) {
    switch (validationState) {
      case ValidationState.valid:
        return context.themes.colors.inputField.greenBorder;
      case ValidationState.invalid:
        return context.themes.colors.inputField.borderError;
      case ValidationState.normal:
        return defaultBorderColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = _getBorderColor(context);
    return SizedBox(
      height: height,
      width: width,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: textStyle,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          hintText: hintText,
          hintStyle: hintTextStyle,
          filled: true,
          fillColor: bgColor,
          suffixIcon: icon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
        ),
      ),
    );
  }
}
