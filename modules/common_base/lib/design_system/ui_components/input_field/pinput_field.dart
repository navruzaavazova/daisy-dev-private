import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class PinputField extends StatelessWidget {
  const PinputField({
    required this.length,
    required this.otpController,
    required this.otpFocusNode,
    required this.textStyle,
    required this.fillColor,
    required this.borderColor,
    this.width = 46,
    this.height = 44,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    super.key,
  });
  final int length;
  final TextEditingController otpController;
  final FocusNode otpFocusNode;
  final double width;
  final double height;
  final TextStyle textStyle;

  final Function(String)? onChanged;
  final Function(String)? onCompleted;
  final String? errorText;
  final Color fillColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final bool isError = errorText?.isNotEmpty ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pinput(
          length: length,
          controller: otpController,
          focusNode: otpFocusNode,
          defaultPinTheme: PinTheme(
            padding: EdgeInsets.all(2),
            width: width,
            height: height,
            textStyle: textStyle.copyWith(
              color: isError
                  ? color.inputField.inputError
                  : color.textColors.textBrand700,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fillColor,
              border: Border.all(
                color: isError ? color.inputField.inputError : borderColor,
              ),
            ),
          ),
          onChanged: onChanged,
          onCompleted: onCompleted,
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 10.w,
            top: 4.h,
          ),
          child: Text(
            errorText ?? '',
            style: TextStyle(color: color.inputField.inputError),
          ),
        )
      ],
    );
  }
}
