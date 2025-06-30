import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatefulWidget {
  const CustomInputField({
    super.key,
    required this.hintText,
    this.controller,
    this.borderRadius = 28,
    this.bgColor = DaisyThemeColors.white,
    required this.hintTextStyle,
    required this.textStyle,
    this.defaultBorderColor = DaisyThemeColors.greyScale300,
    this.verticalPadding = 10,
    this.horizontalPadding = 16,
    this.height = 40,
    this.width = double.infinity,
    this.obscureToggleEnabled = false,
    this.validationState = ValidationState.normal,
    this.cursorColor = DaisyThemeColors.warmBlack20,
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

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  Color _getBorderColor(BuildContext context) {
    switch (widget.validationState) {
      case ValidationState.valid:
        return context.themes.colors.inputField.greenBorder;
      case ValidationState.invalid:
        return context.themes.colors.inputField.inputError;
      case ValidationState.normal:
        return widget.defaultBorderColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = _getBorderColor(context);

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: TextField(
        controller: widget.controller,
        obscureText: widget.obscureToggleEnabled,
        style: widget.textStyle,
        cursorWidth: 1,
        cursorColor: widget.cursorColor,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: widget.horizontalPadding,
            vertical: widget.verticalPadding,
          ),
          hintText: widget.hintText,
          hintStyle: widget.hintTextStyle,
          filled: true,
          fillColor: widget.bgColor,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            borderSide: BorderSide(color: borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
        ),
      ),
    );
  }
}
