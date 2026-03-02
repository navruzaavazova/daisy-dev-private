import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({

    required this.bgColor,
    required this.textStyle,
    required this.defaultBorderColor,
    required this.cursorColor,
    this.hintText,
    this.hintTextStyle,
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
    this.label,
    super.key,
  });

  final String? hintText;
  final TextEditingController? controller;
  final double borderRadius;
  final Color bgColor;
  final TextStyle? hintTextStyle;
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
  final String? label;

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
    // final color = context.themes.colors;
    final borderColor = _getBorderColor(context, inputColor);

    return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Container(
      height: height,
      width: width,
      padding: EdgeInsets.symmetric(
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(
            color: borderColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
  textBaseline: TextBaseline.alphabetic,
        children: [
          if (label != null) ...[
            SizedBox(
              width: 100.w,
              child: Text(
                label!,
                style: textStyle,
              ),
            ),
            SizedBox(width: 8.w),
          ],
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: obscureToggleEnabled,
              obscuringCharacter: '*',
              style: textStyle,
              cursorColor: cursorColor,
              validator: validator,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintTextStyle,
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    ),

    if (errorText != null)
      Padding(
        padding: EdgeInsets.only(left: 10.w, top: 4.h),
        child: Text(
          errorText!,
          style: TextStyle(color: inputColor.inputError),
        ),
      ),
  ],
);
  }
}
