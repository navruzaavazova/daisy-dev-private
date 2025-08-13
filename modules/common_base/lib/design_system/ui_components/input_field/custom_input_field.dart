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
    this.borderRadius = 28,
    this.verticalPadding = 10,
    this.horizontalPadding = 16,
    this.height = 40,
    this.width = double.infinity,
    this.obscureToggleEnabled = false,
    this.validationState = ValidationState.normal,
    this.controller,
    this.validator,
    this.onChanged,
    this.errorText,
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
  final Function(String)? onChanged;
  final String? errorText;

  Color _getBorderColor(BuildContext context, InputFieldColors color) {
    switch (validationState) {
      case ValidationState.valid:
        return color.greenBorder;
      case ValidationState.invalid:
        return color.inputError;
      case ValidationState.normal:
        return defaultBorderColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputColor = context.themes.colors.inputField;
    final borderColor = _getBorderColor(context, inputColor);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: height,
          width: width,
          child: TextFormField(
            onChanged: onChanged,
            controller: controller,
            obscureText: obscureToggleEnabled,
            style: textStyle.copyWith(
              color: validationState == ValidationState.invalid
                  ? inputColor.inputError
                  : textStyle.color,
            ),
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
                borderSide: BorderSide(
                  color: borderColor,
                ),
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
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 10.w,
            top: 4.h
          ),
          child: Text(
            errorText ?? '',
            style: TextStyle(
              color: inputColor.inputError,
            ),
          ),
        )
      ],
    );
  }
}
