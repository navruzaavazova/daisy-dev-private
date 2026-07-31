import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomInputField extends StatefulWidget {
  const CustomInputField({
    required this.bgColor,
    required this.textStyle,
    required this.defaultBorderColor,
    required this.cursorColor,
    this.hintText,
    this.hintTextStyle,
    this.borderRadius = 16,
    this.verticalPadding = 14,
    this.horizontalPadding = 16,
    this.height = 56,
    this.width = double.infinity,
    this.obscureToggleEnabled = false,
    this.validationState = ValidationState.normal,
    this.controller,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.label,
    this.prefixIcon,
    this.focusNode,
    this.textInputAction,
    this.keyboardType,
    this.inputFormatters,
    this.showShadow = false,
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
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final String? label;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool showShadow;

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureToggleEnabled;
  }

  Color _getBorderColor(InputFieldColors color) {
    switch (widget.validationState) {
      case ValidationState.valid:
        return color.greenBorder;
      case ValidationState.invalid:
        return color.borderError;
      case ValidationState.normal:
        return widget.defaultBorderColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputColor = context.themes.colors.inputField;
    final textColor = context.themes.colors.textColors;
    final borderColor = _getBorderColor(inputColor);
    final icon = Assets.icons;
    final bool isError = widget.validationState == ValidationState.invalid;
    final errorText = isError ? widget.errorText : null;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(color: borderColor, width: 1),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: widget.textStyle,
          ),
          SizedBox(height: 8.h),
        ],
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: widget.showShadow
                ? const [
                    BoxShadow(
                      color: Color(0x080A0D14),
                      offset: Offset(0, 1),
                      blurRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: SizedBox(
            height: widget.height,
            width: widget.width,
            child: TextFormField(
              controller: widget.controller,
              focusNode: widget.focusNode,
              obscureText: _isObscured,
              obscuringCharacter: '*',
              style: widget.textStyle.copyWith(
                color: isError ? textColor.textPrimary600 : widget.textStyle.color,
              ),
              cursorColor: widget.cursorColor,
              validator: widget.validator,
              onChanged: widget.onChanged,
              onFieldSubmitted: widget.onSubmitted,
              textInputAction: widget.textInputAction,
              keyboardType: widget.keyboardType,
              inputFormatters: widget.inputFormatters,
              decoration: InputDecoration(
                filled: true,
                fillColor: isError ? inputColor.inputError : widget.bgColor,
                hintText: widget.hintText,
                hintStyle: widget.hintTextStyle,
                contentPadding: EdgeInsets.symmetric(
                  vertical: widget.verticalPadding,
                  horizontal: widget.horizontalPadding,
                ),
                prefixIcon: widget.prefixIcon != null
                    ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        child: widget.prefixIcon,
                      )
                    : null,
                prefixIconConstraints: widget.prefixIcon != null ? const BoxConstraints() : null,
                suffixIcon: widget.obscureToggleEnabled
                    ? GestureDetector(
                        onTap: () => setState(() => _isObscured = !_isObscured),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          child: icon.eye.svg(
                            width: 20.w,
                            height: 20.h,
                          ),
                        ),
                      )
                    : null,
                suffixIconConstraints: widget.obscureToggleEnabled ? const BoxConstraints() : null,
                border: border,
                enabledBorder: border,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(color: borderColor, width: 1.5),
                ),
                errorBorder: border,
                focusedErrorBorder: border,
                errorStyle: const TextStyle(height: 0, fontSize: 0),
              ),
            ),
          ),
        ),
        ConstrainedBox(
          // minHeight резервирует место как раньше (лэйаут не прыгает при
          // отсутствии ошибки), но длинный текст растёт вниз и переносится,
          // а не обрезается фиксированной высотой.
          constraints: BoxConstraints(minHeight: 20.h),
          child: Padding(
            padding: EdgeInsets.only(left: 4.w, top: 6.h),
            child: Opacity(
              opacity: errorText == null ? 0 : 1,
              child: Text(
                errorText ?? '',
                style: widget.textStyle.copyWith(
                  color: textColor.textPrimary600,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
