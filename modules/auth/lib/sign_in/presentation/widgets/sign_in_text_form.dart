import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

class SignInTextForm extends StatelessWidget {
  const SignInTextForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.state,
    this.onChanged,
    this.email,
    this.password,
    this.nonField,
  });
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final SignInState state;
  final Function(String)? onChanged;
  final String? email;
  final String? password;
  final String? nonField;
  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icon = Assets.icons;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Column(
        spacing: 10.h,
        children: [
          CustomInputField(
            label: locale.email,
            hintText: 'example@mail.com',
            controller: emailController,
            textStyle: textStyle.body.oRBody14,
            borderRadius: 10.r,
            hintTextStyle: textStyle.body.oRBody14
                .copyWith(color: color.inputField.hintTextColor),
            height: 50.h,
            bgColor: color.inputField.bgActive,
            prefixIcon: icon.icNewMail.svg(
              width: 20.w,
              height: 20.h,
            ),
            defaultBorderColor: color.inputField.greenBorder,
            cursorColor: color.inputField.cursorColor,
            validator: (value) {
              if (!EmailValidator.validate(emailController.text)) {
                return "Error";
              } else {
                return null;
              }
            },
            errorText: email,
            validationState: state.signInStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignInBloc>().add(
                  SignInResetEvent(),
                ),
          ),
          CustomInputField(
            hintText: '********',
            controller: passwordController,
            label: locale.password,
            hintTextStyle: textStyle.body.oRBody14
                .copyWith(color: color.inputField.hintTextColor),
            textStyle: textStyle.body.oRBody14,
            borderRadius: 10.r,
            height: 50.h,
            prefixIcon: icon.lock.svg(
              width: 20.w,
              height: 20.h,
            ),
            obscureToggleEnabled: true,
            bgColor: color.inputField.bgActive,
            defaultBorderColor: color.inputField.greenBorder,
            cursorColor: color.inputField.cursorColor,
            validationState: state.signInStatus.isError
                ? ValidationState.invalid
                : ValidationState.normal,
            onChanged: (value) => context.read<SignInBloc>().add(
                  SignInResetEvent(),
                ),
            errorText: password ?? nonField,
          ),
        ],
      ),
    );
  }
}
