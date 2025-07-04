import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpTextForm extends StatelessWidget {
  const SignUpTextForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        spacing: 24.h,
        children: [
          CustomInputField(
            hintText: locale.name,
            controller: nameController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: 28.r,
            height: 40.h,
          ),
          CustomInputField(
            hintText: locale.emailDomain,
            controller: emailController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: 28.r,
            height: 40.h,
          ),
          CustomInputField(
            hintText: locale.password,
            controller: passwordController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: 28.r,
            height: 40.h,
            obscureToggleEnabled: true,
          ),
          CustomInputField(
            hintText: locale.confirmPassword,
            controller: confirmPasswordController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: 28.r,
            height: 40.h,
            obscureToggleEnabled: true,
          ),
        ],
      ),
    );
  }
}
