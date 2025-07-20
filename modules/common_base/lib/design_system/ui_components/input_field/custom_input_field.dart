import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({
    required this.hintText,
    required this.bgColor,
    required this.hintTextStyle,
    required this.textStyle,
    required this.defaultBorderColor,
    required this.cursorColor,
    this.controller,
    this.borderRadius = 28,
    this.verticalPadding = 10,
    this.horizontalPadding = 16,
    this.height = 40,
    this.width = double.infinity,
    this.obscureToggleEnabled = false,
    this.validationState = ValidationState.normal,
    this.validator,
    super.key,
  });

  final String hintText;
  final TextEditingController? controller;
  final double borderRadius;
  final Color bgColor;
  final TextStyle hintTextStyle;
  final TextStyle textStyle;
  final Color defaultBorderColor;
  final double verticalPadding;
  final double horizontalPadding;
  final double height;
  final double? width;
  final bool obscureToggleEnabled;
  final ValidationState validationState;
  final Color cursorColor;
  final String? Function(String?)? validator;

  Color _getBorderColor(BuildContext context) {
    switch (validationState) {
      case ValidationState.valid:
        return context.themes.colors.inputField.greenBorder;
      case ValidationState.invalid:
        return context.themes.colors.inputField.inputError;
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
      child: TextFormField(
        controller: controller,
        obscureText: obscureToggleEnabled,
        style: textStyle,
        cursorWidth: 1,
        cursorColor: cursorColor,
        validator: validator,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          hintText: hintText,
          hintStyle: hintTextStyle,
          filled: true,
          fillColor: bgColor,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius,
            ),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              borderRadius,
            ),
            borderSide: BorderSide(
              color: borderColor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
