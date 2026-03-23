import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({
    super.key,
    required this.router,
  });

  final VerifyScreenRouter router;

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

  @override
  void initState() {
    super.initState();
    _startTimer();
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
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        locale.verifyUsingOTP,
                        style: textStyle.heading.cDSBHead36.copyWith(
                          color: color.textColors.textBrand700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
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
                    "example@gmail.com",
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
                      fillColor: color.button.secondary50,
                      length: 4,
                      width: 78.02.w,
                      height: 78.02.h,
                      otpController: otpController,
                      otpFocusNode: otpFocusNode,
                      textStyle: textStyle.body.sfMBody20.copyWith(
                        fontSize: 40.sp,
                      ),
                      borderColor: color.button.brand200,
                      onChanged: (value) {
                        setState(() {});
                      },
                      onCompleted: (value) {
                        widget.router.navigateToInfoSaved(context);
                      },
                    ),
                  ),
                  Text(
                    "${locale.resendOTP} $formattedTime ${locale.sec}",
                    style: textStyle.body.sfMBody14.copyWith(
                      fontSize: 12.sp,
                      color: color.textColors.textGray600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
