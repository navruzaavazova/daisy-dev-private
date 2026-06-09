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
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    emailController.addListener(_onEmailChanged);
  }

  void _onEmailChanged() {
    final canSubmit = emailController.text.trim().isNotEmpty;
    if (canSubmit != _canSubmit) {
      setState(() => _canSubmit = canSubmit);
    }
  }

  @override
  void dispose() {
    emailController.removeListener(_onEmailChanged);
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;
    final bloc = context.read<ForgotPasswordBloc>();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      backgroundColor: color.bgColors.bgWhite,
      appBar: AppBar(
        backgroundColor: color.colorTransparent.transparent,
        leading: IconButton(
          onPressed: () => widget.router.navigateToBack(context),
          icon: icon.chevronLeft.svg(
            width: 20.w,
            height: 20.h,
            colorFilter: ColorFilter.mode(
              color.textColors.textBrand900,
              BlendMode.srcIn,
            ),
          ),
        ),
        title: Text(
          locale.forgotPassword,
          style: textStyle.body.cDMBody24,
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                  return Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 40.h, bottom: 20.h),
                        child: image.newAiPetal.image(
                          fit: BoxFit.contain,
                          width: 170.w,
                          height: 170.h,
                        ),
                      ),
                      Text(
                        locale.enterEmail,
                        textAlign: TextAlign.center,
                        style: textStyle.heading.cDMHead24.copyWith(
                          color: color.textColors.textBrand900,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      CustomInputField(
                        hintText: locale.emailDomain,
                        controller: emailController,
                        textStyle: textStyle.body.oRBody14,
                        hintTextStyle: textStyle.body.oRBody14.copyWith(
                          color: color.inputField.hintTextColor,
                        ),
                        borderRadius: 10.r,
                        height: 50.h,
                        bgColor: color.inputField.bgActive,
                        defaultBorderColor: color.inputField.greenBorder,
                        cursorColor: color.inputField.cursorColor,
                        showShadow: true,
                        validationState:
                            state.status.isError ? ValidationState.invalid : ValidationState.normal,
                        validator: (value) {
                          if (!EmailValidator.validate(value ?? '')) {
                            return 'Error';
                          }
                          return null;
                        },
                        errorText: state.message,
                        onChanged: (_) => bloc.add(ResetEmailEvent()),
                      ),
                      const Spacer(),
                      CustomButton(
                        onPressed: _canSubmit && !state.status.isLoading
                            ? () => bloc.add(
                                  SetSentOtpEvent(
                                    email: emailController.text,
                                  ),
                                )
                            : null,
                        isLoading: state.status.isLoading,
                        borderRadius: 40.r,
                        buttonColor: _canSubmit ? color.button.bgDark200 : color.button.bgGrey200,
                        height: 71.h,
                        width: double.infinity,
                        child: Text(
                          locale.tContinue,
                          style: textStyle.body.pMBody20.copyWith(
                            color: _canSubmit
                                ? color.textColors.textWhite
                                : color.textColors.textSoft400,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      UnderlineText(
                        underlined: locale.signUp,
                        plain: locale.dontHaveAccount,
                        textStyle: textStyle.body.rBody14,
                        underlineOnLeft: false,
                        onTap: () => widget.router.navigateToSignUp(context),
                      ),
                      SizedBox(height: 16.h),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
