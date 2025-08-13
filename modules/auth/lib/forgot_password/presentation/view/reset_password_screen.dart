import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.router,
    required this.email,
    required this.otp,
  });
  final ResetPasswordRouter router;
  final String email;
  final String otp;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    String? newPasswordError;
    String? confirmPassword;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: color.bgColors.bgWarmBlack,
        leading: IconButton(
          onPressed: () => widget.router.navigateToBack(
            context,
          ),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: color.button.bgSecondary,
          ),
        ),
      ),
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
            listener: (context, state) {
          if (state.status.isSuccess) {
            widget.router.navigateToSignIn(
              context,
            );
          } else if (state.status.isError) {
            newPasswordError = state.newPassword?.first;
            confirmPassword = state.nonFieldErrors?.first;
            if (state.error?.message == locale.serverError) {
              showDialog(
                context: context,
                builder: (context) => ServerErrorDialog(
                  navigateToBack: () => widget.router.navigateToBack(context),
                ),
              );
            }
          }
        }, builder: (context, bloc) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h),
            child: Align(
              alignment: Alignment.topCenter,
              child: Column(
                spacing: 24.h,
                children: [
                  SizedBox(height: 50.h),
                  assets.happyMainIcon.svg(
                    height: 87.h,
                    width: 86.w,
                  ),
                  AuthTitleText(
                    title: locale.resetPasswordHere,
                    subtitle: locale.nowChangePassword,
                  ),
                  Column(
                    spacing: 10.h,
                    children: [
                      CustomInputField(
                        hintText: locale.newPassword,
                        controller: passwordController,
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
                        errorText: newPasswordError,
                        onChanged: (p0) =>
                            context.read<ResetPasswordBloc>().add(
                                  ResetSendEvent(),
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
                        bgColor: color.inputField.bgActive,
                        defaultBorderColor: color.inputField.greyBorder,
                        cursorColor: color.inputField.cursorColor,
                        errorText: confirmPassword,
                        onChanged: (p0) =>
                            context.read<ResetPasswordBloc>().add(
                                  ResetSendEvent(),
                                ),
                      ),
                    ],
                  ),
                  CustomButton(
                    onPressed: () => context.read<ResetPasswordBloc>().add(
                          SetResetPasswordEvent(
                            email: widget.email,
                            otpCode: widget.otp,
                            newPassword: passwordController.text,
                            confirmPassword: confirmPasswordController.text,
                          ),
                        ),
                    borderRadius: 28.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: Text(
                      locale.tConfirm,
                      style: textStyle.body.mBody14.copyWith(
                        color: color.textColors.textWarmBlack,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
