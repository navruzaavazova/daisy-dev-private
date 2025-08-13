import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class PinputField extends StatelessWidget {
  const PinputField({
    required this.length,
    required this.otpController,
    required this.otpFocusNode,
    required this.textStyle,
    required this.borderRadius,
    required this.inputColor,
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
  final double borderRadius;
  final Function(String)? onChanged;
  final Function(String)? onCompleted;
  final String? errorText;
  final InputFieldColors inputColor;

  @override
  Widget build(BuildContext context) {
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
              color: isError ? inputColor.inputError : inputColor.activeColor,
            ),
            decoration: BoxDecoration(
              color: inputColor.bgActive,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: isError ? inputColor.inputError : inputColor.activeColor,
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
            style: TextStyle(color: inputColor.inputError),
          ),
        )
      ],
    );
  }
}
