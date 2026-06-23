import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({
    super.key,
    required this.router,
    required this.email,
  });

  final VerifyScreenRouter router;
  final String email;

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();
  Timer? _timer;
  int _secondsLeft = 600;

  String get formattedTime {
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() {
          _secondsLeft--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _restartTimer() {
    setState(() => _secondsLeft = 600);
    _startTimer();
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
    final password = context.read<SignUpFormBloc>().state.password ?? '';
    context.read<VerifyCodeBloc>().add(
          SetAutoSignInCredentialsEvent(
            email: widget.email,
            password: password,
          ),
        );
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;

    return BlocConsumer<VerifyCodeBloc, VerifyCodeState>(
      listenWhen: (previous, current) =>
          previous.verifyCodeStatus != current.verifyCodeStatus ||
          previous.resendCodeStatus != current.resendCodeStatus ||
          previous.autoSignInStatus != current.autoSignInStatus,
      listener: (context, state) {
        if (state.autoSignInStatus == Statuses.success) {
          widget.router.navigateToInfoSaved(context);
        }
        if (state.resendCodeStatus == Statuses.success) {
          _restartTimer();
        }
      },
      builder: (context, state) {
        final isVerifying = state.verifyCodeStatus == Statuses.loading;
        final isResending = state.resendCodeStatus == Statuses.loading;
        final isTimerFinished = _secondsLeft == 0;
        final hasOtpError = state.verifyCodeStatus == Statuses.error ||
            (state.verifyCodeStatus == Statuses.success && state.otpValid == false);

        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              Positioned.fill(
                child: image.bgSignIn.image(fit: BoxFit.cover),
              ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      SizedBox(height: 8.h),
                      Row(
                        spacing: 5.h,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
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
                          Text(
                            locale.verifyOTP,
                            style: textStyle.heading.cDSBHead36.copyWith(
                              color: color.textColors.textBrand700,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7.h),
                      Divider(
                        height: 1.h,
                        color: color.progressColors.lineGrey400,
                        indent: 12.w,
                        endIndent: 12.w,
                      ),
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
                          errorText: hasOtpError ? state.errorMessage ?? 'Invalid OTP code' : null,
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
                          onChanged: (value) {
                            setState(() {});
                          },
                          onCompleted: (value) {
                            if (!isVerifying) {
                              context.read<VerifyCodeBloc>().add(
                                    SetVerifyCodeEvent(
                                      email: widget.email,
                                      otp: value,
                                    ),
                                  );
                            }
                          },
                        ),
                      ),
                      if (isVerifying) ...[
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
                      if (!isTimerFinished)
                        Text(
                          "${locale.resendOTP} $formattedTime ${locale.sec}",
                          style: textStyle.body.sfMBody14.copyWith(
                            fontSize: 12.sp,
                            color: color.textColors.textGray600,
                          ),
                        )
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Didn’t receive the code? ",
                              style: textStyle.body.sfMBody14.copyWith(
                                fontSize: 12.sp,
                                color: color.textColors.textGray600,
                              ),
                            ),
                            GestureDetector(
                              onTap: isResending
                                  ? null
                                  : () {
                                      context.read<VerifyCodeBloc>().add(
                                            ResendCodeEvent(email: widget.email),
                                          );
                                    },
                              child: Text(
                                'Resend it.',
                                style: textStyle.body.sfMBody14.copyWith(
                                  fontSize: 12.sp,
                                  color: color.textColors.textBrand700,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
