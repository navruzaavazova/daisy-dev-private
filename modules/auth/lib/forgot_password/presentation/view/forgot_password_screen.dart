import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
    required this.router,
  });
  final ForgotPasswordRouter router;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final bloc = context.read<ForgotPasswordBloc>();
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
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
      body: SafeArea(
        child: BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
          listener: (context, state) {
            if (state.status.isSuccess) {
              widget.router.navigateToVerifyOtp(
                context: context,
                email: emailController.text,
              );
            } else if (state.status.isError) {
              if (state.error?.message == locale.serverError) {
                showDialog(
                  context: context,
                  builder: (context) => ServerErrorDialog(
                    navigateToBack: () => widget.router.navigateToBack(context),
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.h),
              child: Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    SizedBox(height: 50.h),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 24.h,
                      ),
                      child: assets.happyMainIcon.svg(
                        height: 87.h,
                        width: 86.w,
                      ),
                    ),
                    AuthTitleText(
                      title: locale.letGetYouBack,
                      subtitle: locale.enterQuickCode,
                    ),
                    SizedBox(
                      height: 24.h,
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
                        if (!EmailValidator.validate(value ?? '')) {
                          return 'Error';
                        } else {
                          return null;
                        }
                      },
                      errorText: state.emailError?.first,
                      onChanged: (p0) => bloc.add(
                        ResetEmailEvent(),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 10.h,
                        bottom: 24.h,
                      ),
                      child: CustomButton(
                        onPressed: () => bloc.add(
                          SetSentOtpEvent(
                            email: emailController.text,
                          ),
                        ),
                        borderRadius: 28.r,
                        buttonColor: color.button.bgPrimary,
                        height: 40.h,
                        width: double.infinity,
                        child: Text(
                          locale.tContinue,
                          style: textStyle.body.mBody14.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                        ),
                      ),
                    ),
                    UnderlineText(
                      underlined: locale.signUp,
                      plain: locale.dontHaveAccount,
                      textStyle: textStyle.body.rBody14,
                      underlineOnLeft: false,
                      onTap: () => widget.router.navigateToSignUp(context),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
