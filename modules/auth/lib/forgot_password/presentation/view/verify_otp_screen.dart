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
  final FocusNode otpFocusNode = FocusNode();

  @override
  void dispose() {
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;
    String? errorText;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      backgroundColor: color.bgColors.bgWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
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
          locale.verifyOTP,
          style: textStyle.heading.cDSBHead36.copyWith(
            color: color.textColors.textBrand700,
          ),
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
              child: BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
                listener: (context, state) {
                  if (state.status.isSuccess) {
                    widget.router.navigateToResetPassword(
                      context: context,
                      email: widget.email,
                      otp: state.otpValue ?? otpController.text,
                    );
                  } else if (state.status.isError) {
                    errorText = state.errorDetail;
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
                      image.lockImage.image(
                        fit: BoxFit.contain,
                        width: 150.h,
                        height: 150.h,
                      ),
                      Text(
                        locale.weveSentVerificationCode,
                        textAlign: TextAlign.center,
                        style: textStyle.body.gRBody20.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                      Text(
                        widget.email,
                        textAlign: TextAlign.center,
                        style: textStyle.body.gRBody20.copyWith(
                          color: color.textColors.textTertiary600,
                          fontSize: 14.sp,
                        ),
                      ),
                      Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 230.w),
                          child: Text(
                            locale.pleaseCheck,
                            textAlign: TextAlign.center,
                            style: textStyle.body.gRBody20.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 23.h, bottom: 10.h),
                        child: PinputField(
                          errorText: errorText,
                          fillColor: color.button.secondary50,
                          length: 6,
                          width: 78.02.w,
                          height: 78.02.h,
                          otpController: otpController,
                          otpFocusNode: otpFocusNode,
                          textStyle: textStyle.body.sfMBody20.copyWith(
                            fontSize: 25.sp,
                          ),
                          borderColor: color.button.brand200,
                          onChanged: (_) => context.read<VerifyOtpBloc>().add(
                                ResetVerifyOtpEvent(),
                              ),
                          onCompleted: (value) {
                            context.read<VerifyOtpBloc>().add(
                                  SetOtpCompletedEvent(otpValue: value),
                                );
                          },
                        ),
                      ),
                      if (state.status.isLoading) ...[
                        SizedBox(height: 8.h),
                        SizedBox(
                          width: 20.w,
                          height: 20.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: color.button.brand200,
                          ),
                        ),
                      ],
                      const Spacer(),
                      CustomButton(
                        onPressed: () {
                          if (state.otpValue != null && (state.otpValue?.isNotEmpty ?? false)) {
                            context.read<VerifyOtpBloc>().add(
                                  SetVerifyOtpEvent(email: widget.email),
                                );
                          }
                        },
                        isLoading: state.status.isLoading,
                        borderRadius: 40.r,
                        buttonColor: color.button.bgDark200,
                        height: 71.h,
                        width: double.infinity,
                        child: Text(
                          locale.verify,
                          style: textStyle.body.pMBody20.copyWith(
                            color: color.textColors.textWhite,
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
