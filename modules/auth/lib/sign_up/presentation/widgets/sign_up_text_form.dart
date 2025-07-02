import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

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
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.responsive(
          24,
        ),
      ),
      child: Column(
        spacing: context.responsive(24),
        children: [
          CustomInputField(
            hintText: 'Name',
            controller: nameController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
          ),
          CustomInputField(
            hintText: 'email@domain.com',
            controller: emailController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
          ),
          CustomInputField(
            hintText: 'Password',
            controller: passwordController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
            obscureToggleEnabled: true,
          ),
          CustomInputField(
            hintText: 'Confirm password',
            controller: confirmPasswordController,
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
            obscureToggleEnabled: true,
          ),
        ],
      ),
    );
  }
}
