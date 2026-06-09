import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:health_sports/health_sports.dart';

class BluetoothPairingScreen extends StatefulWidget {
  const BluetoothPairingScreen({
    required this.router,
    required this.deviceType,
    this.hasError = false,
    this.onPairKeyChanged,
    this.onPairKeyCompleted,
    super.key,
  });

  final BluetoothPairingRouter router;
  final String deviceType;
  final bool hasError;
  final ValueChanged<String>? onPairKeyChanged;
  final ValueChanged<String>? onPairKeyCompleted;

  @override
  State<BluetoothPairingScreen> createState() => _BluetoothPairingScreenState();
}

class _BluetoothPairingScreenState extends State<BluetoothPairingScreen> {
  final TextEditingController otpController = TextEditingController();
  final FocusNode otpFocusNode = FocusNode();
  Timer? _timer;
  int _secondsLeft = 120;
  bool _showAccountAdded = false;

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

  // void _restartTimer() {
  //   setState(() => _secondsLeft = 600);
  //   _startTimer();
  // }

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
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      resizeToAvoidBottomInset: false,
      appBar: MainTopBar(
        onBackPressed: () => widget.router.back(context),
        title: locale.health,
        icon: Padding(
          padding: EdgeInsets.all(17),
          child: icon.healthIcon.svg(
            width: 18.w,
            height: 18.h,
            colorFilter: ColorFilter.mode(
              color.textColors.textBrand700,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: _showAccountAdded
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 5.h),
                child: Column(
                  children: [
                    Expanded(
                      child: AccountAdded(
                        isSuccess: true,
                        title: locale.connectionPending,
                        goDashboard: () => widget.router.backWithDevice(
                          context,
                          widget.deviceType,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 5.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    image.pairKeyLogo.image(
                      width: 77.w,
                      height: 94.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 18.h),
                    Text(
                      locale.enterPairKey,
                      style: textStyle.body.cDSBBody24,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      locale.pairKeyDescription,
                      style: textStyle.body.sfRBody14.copyWith(
                        color: color.textColors.textBlack.withValues(alpha: 0.6),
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
                          setState(() => _showAccountAdded = true);
                        },
                      ),
                    ),
                    Center(
                      child: Text(
                        "${locale.resendPairKeyAfter} $formattedTime ${locale.sec}",
                        style: textStyle.body.sfMBody14.copyWith(
                          fontSize: 12.sp,
                          color: color.textColors.textGray600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
