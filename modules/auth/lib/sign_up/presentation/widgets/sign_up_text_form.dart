import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

class SignUpTextForm extends StatelessWidget {
  const SignUpTextForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.state,
    this.nameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,

  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String? nameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final SignUpState state;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        spacing: 10.h,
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
            bgColor: color.inputField.bgActive,
            defaultBorderColor: color.inputField.greyBorder,
            cursorColor: color.inputField.cursorColor,
            errorText: nameError,
            validationState: state.signUpStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignUpBloc>().add(
                  SignUpResetEvent(),
                ),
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
            bgColor: color.inputField.bgActive,
            defaultBorderColor: color.inputField.greyBorder,
            cursorColor: color.inputField.cursorColor,
            validator: (value) {
              if (!EmailValidator.validate(emailController.text)) {
                return "Error";
              } else {
                return null;
              }
            },
            errorText: emailError,
            validationState: state.signUpStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignUpBloc>().add(
                  SignUpResetEvent(),
                ),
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
            bgColor: color.inputField.bgActive,
            defaultBorderColor: color.inputField.greyBorder,
            cursorColor: color.inputField.cursorColor,
            errorText: passwordError,
            validationState: state.signUpStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignUpBloc>().add(
                  SignUpResetEvent(),
                ),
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
            bgColor: color.inputField.bgActive,
            defaultBorderColor: color.inputField.greyBorder,
            cursorColor: color.inputField.cursorColor,
            errorText: confirmPasswordError,
            validationState: state.signUpStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignUpBloc>().add(
                  SignUpResetEvent(),
                ),
          ),
        ],
      ),
    );
  }
}
