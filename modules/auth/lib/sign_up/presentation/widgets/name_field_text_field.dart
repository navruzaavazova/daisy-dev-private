  import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameTextField extends StatelessWidget {
  const NameTextField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  final TextEditingController controller;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return TextField(
      controller: controller,
      style: textStyle.body.gMBody16.copyWith(
        color: color.textColors.textStrong950,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: textStyle.body.oRBody14.copyWith(
          color: color.textColors.textSoft400,
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Assets.icons.userNew.svg(
            width: 20.w,
            height: 20.w,
            colorFilter: ColorFilter.mode(
              color.textColors.textSoft400,
              BlendMode.srcIn,
            ),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: color.button.bgSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 13.w,
          vertical: 13.h,
        ),
      ),
    );
  }
}
