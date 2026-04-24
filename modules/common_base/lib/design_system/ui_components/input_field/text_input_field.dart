import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextInputField extends StatelessWidget {
  const TextInputField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.maxLines,
    this.maxLength,
    this.minLines,
    this.maxLengthEnforcement,
    this.onTap,
    this.readOnly,
    this.onlyNumbers = false, // new parameter with default value
    super.key,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final bool? readOnly;
  final bool onlyNumbers;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return Row(
      spacing: 20.w,
      children: [
        Text(
          label,
          style: textStyle.body.sbBody16,
        ),
        Expanded(
          child: TextField(
            cursorColor: color.textColors.textWhite,
            controller: controller,
            readOnly: readOnly ?? false,
            style: textStyle.body.rBody14,
            maxLength: maxLength,
            minLines: minLines,
            maxLines: maxLines,
            maxLengthEnforcement: maxLengthEnforcement,
            keyboardType: onlyNumbers
                ? TextInputType.number
                : TextInputType.text, // 🔹 выбор клавиатуры
            inputFormatters: onlyNumbers
                ? [FilteringTextInputFormatter.digitsOnly]
                : null, // numbers only input formatter
            decoration: InputDecoration(
              counterStyle: textStyle.body.rBody12,
              hintText: hintText,
              hintStyle: textStyle.body.rBody14.copyWith(
                color: color.textColors.textWhite.withValues(alpha: 0.7),
              ),
              contentPadding: EdgeInsets.only(top: readOnly == true ? 0 : 15.h),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: color.textColors.textWhite.withValues(alpha: 0.7),
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: color.textColors.textWhite.withValues(alpha: 0.5),
                  width: 2,
                ),
              ),
            ),
            onTap: onTap,
          ),
        ),
      ],
    );
  }
}
