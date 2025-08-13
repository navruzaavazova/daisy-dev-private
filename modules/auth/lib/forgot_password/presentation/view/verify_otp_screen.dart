import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({
    required this.router,
    required this.email,
    super.key,
  });
  final VerifyOtpRouter router;
  final String email;

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    String? errorText;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: color.bgColors.bgWarmBlack,
        leading: IconButton(
          onPressed: () => widget.router.navigateToForgotPassword(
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.h),
          child: Align(
            alignment: Alignment.topCenter,
            child: BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
              listener: (context, state) {
                if (state.status.isSuccess) {
                  widget.router.navigateToResetPassword(
                    context: context,
                    email: widget.email,
                    otp: state.otpValue ?? otpController.text,
                  );
                } else if (state.status.isError) {
                  final message = state.errorDetail;
                  errorText = message;
                  if (state.error?.message == locale.serverError) {
                    showDialog(
                      context: context,
                      builder: (context) => ServerErrorDialog(
                        navigateToBack: () =>
                            widget.router.navigateToBack(context),
                      ),
                    );
                  }
                }
              },
              builder: (context, state) {
                return Column(
                  spacing: 24.h,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 50.h),
                    assets.happyMainIcon.svg(
                      height: 87.h,
                      width: 86.w,
                    ),
                    AuthTitleText(
                      title: locale.letGetYouBack,
                      subtitle: locale.enterQuickCode,
                    ),
                    PinputField(
                      errorText: errorText,
                      length: 6,
                      otpController: otpController,
                      otpFocusNode: FocusNode(),
                      textStyle: textStyle.body.sbBody16.copyWith(
                        color: color.textColors.textWarmBlack,
                      ),
                      borderRadius: 12,
                      onChanged: (p0) => context.read<VerifyOtpBloc>().add(
                            ResetVerifyOtpEvent(),
                          ),
                      onCompleted: (value) {
                        context.read<VerifyOtpBloc>().add(
                              SetOtpCompletedEvent(
                                otpValue: value,
                              ),
                            );
                      },
                      inputColor: color.inputField,
                    ),
                    CustomButton(
                      onPressed: () {
                        if (state.otpValue != null &&
                            (state.otpValue?.isNotEmpty ?? false)) {
                          context.read<VerifyOtpBloc>().add(
                                SetVerifyOtpEvent(
                                  email: widget.email,
                                ),
                              );
                        }
                      },
                      isLoading: state.status.isLoading,
                      borderRadius: 28.r,
                      buttonColor: color.button.bgPrimary,
                      height: 40.h,
                      width: double.infinity,
                      child: Text(
                        locale.verify,
                        style: textStyle.body.mBody14.copyWith(
                          color: color.textColors.textWarmBlack,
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
