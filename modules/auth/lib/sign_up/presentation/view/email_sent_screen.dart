import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum _Step { enterPassword, otpVerification, otpSuccess }

class EmailSentScreen extends StatefulWidget {
  const EmailSentScreen({
    super.key,
    required this.router,
    this.userName = 'Navruza',
  });

  final EmailSentRouter router;
  final String userName;

  @override
  State<EmailSentScreen> createState() => _EmailSentScreenState();
}

class _EmailSentScreenState extends State<EmailSentScreen> {
  _Step _step = _Step.enterPassword;

  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _passwordObscure = true;
  bool _confirmObscure = true;

  final _otpControllers = List.generate(4, (_) => TextEditingController());
  final _otpFocusNodes = List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_rebuild);
    _confirmController.addListener(_rebuild);
    for (final c in _otpControllers) {
      c.addListener(_rebuild);
    }
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    for (final c in _otpControllers) c.dispose();
    for (final f in _otpFocusNodes) f.dispose();
    super.dispose();
  }

  bool get _passwordsFilled =>
      _passwordController.text.isNotEmpty && _confirmController.text.isNotEmpty;

  void _onButtonTap() {
    switch (_step) {
      case _Step.enterPassword:
        setState(() => _step = _Step.otpVerification);
      case _Step.otpVerification:
        setState(() => _step = _Step.otpSuccess);
      case _Step.otpSuccess:
        widget.router.navigateToSignIn(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final assets = Assets.icons;

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final inputBottom = keyboardHeight > 0 ? keyboardHeight + 16.h : 20.h;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  _buildHeading(textStyle, assets),

                  if (_step != _Step.otpSuccess)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 24.h),
                      child: assets.onboardingFlowerIc.svg(
                        height: 90.h,
                        width: 90.w,
                      ),
                    ),
                  ),
                  if (_step == _Step.otpSuccess)
                    _buildSuccessContent(assets, textStyle)
                  else ...[
                    Text(
                      'Thanks ${widget.userName}!',
                      style: textStyle.body.pLBody26,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      _step == _Step.enterPassword
                          ? 'Enter Your Password'
                          : 'Enter the 4-digit verification\ncode sent to your email',
                      style: textStyle.body.pLBody26,
                    ),
                    if (_step == _Step.otpVerification) ...[
                      SizedBox(height: 32.h),
                      _buildOtpRow(textStyle, color),
                    ],
                  ],
                ],
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              left: 24.w,
              right: 24.w,
              bottom: _step == _Step.otpSuccess ? 20.h : inputBottom,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_step == _Step.enterPassword) ...[
                    _buildPasswordField(
                      controller: _passwordController,
                      hintText: 'Type Password',
                      obscure: _passwordObscure,
                      onToggle: () =>
                          setState(() => _passwordObscure = !_passwordObscure),
                      textStyle: textStyle.body.sfRBody17,
                      color: color,
                    ),
                    SizedBox(height: 16.h),
                    _buildPasswordField(
                      controller: _confirmController,
                      hintText: 'Retype Password',
                      obscure: _confirmObscure,
                      onToggle: () =>
                          setState(() => _confirmObscure = !_confirmObscure),
                      textStyle: textStyle.body.sfRBody17,
                      color: color,
                    ),
                    SizedBox(height: 20.h),
                  ],
                  _buildButton(textStyle, color),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeading(dynamic textStyle, dynamic assets) {
    if (_step == _Step.otpSuccess) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Hey, Navruza',
            style: TextStyle(fontSize: 40.sp, fontWeight: FontWeight.w300, color: context.themes.colors.daisyWareframeColors.black),
          ),
          SizedBox(width: 8.w),
          Padding(
            padding: EdgeInsets.only(top: 8.h),
            child: assets.onboardingFlowerIc.svg(
              height: 40.h,
              width: 40.w,
            ),
          ),
        ],
      );
    }
    return Text(
      'Hey, ${widget.userName}',
      style: textStyle.heading.pLHead56 as TextStyle,
    );
  }

  Widget _buildSuccessContent(dynamic assets, dynamic textStyle) {
    return Column(
      children: [
        SizedBox(height: 8.h),
        Center(
          child: assets.icDoneNew.svg(
            height: 140.h,
            width: 140.w,
          ),
        ),
        SizedBox(height: 24.h),
        Center(
          child: Text(
            'OTP Verification\nSuccessfully Done!',
            style: textStyle.body.pLBody26 as TextStyle,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool obscure,
    required VoidCallback onToggle,
    required TextStyle textStyle,
    required dynamic color,
  }) {
    return SizedBox(
      height: 50.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              obscuringCharacter: '*',
              style: textStyle,
              cursorColor: color.daisyWareframeColors.lightGrey,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: textStyle.copyWith(
                  color: color.daisyWareframeColors.lightGrey,
                ),
                suffixIcon: Icon(
                obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                    size: 30,),
                    suffixIconColor: color.daisyWareframeColors.lightGrey,
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: color.daisyWareframeColors.lightGrey as Color,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: color.daisyWareframeColors.lightGrey as Color,
                  ),
                ),
              ),
            ),
          ),


        ],
      ),
    );
  }

  Widget _buildOtpRow(dynamic textStyle, dynamic color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        4,
        (i) => _buildOtpBox(i, textStyle, color),
      ),
    );
  }

  Widget _buildOtpBox(int index, dynamic textStyle, dynamic color) {
    return Container(
      width: 72.w,
      height: 72.h,
      decoration: BoxDecoration(
        color: (color.daisyWareframeColors.lightGrey as Color)
            .withValues(alpha: 0.3),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: SizedBox(
          width: 36.w,
          child: TextField(
            controller: _otpControllers[index],
            focusNode: _otpFocusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (value) {
              if (value.length == 1 && index < 3) {
                _otpFocusNodes[index + 1].requestFocus();
              } else if (value.isEmpty && index > 0) {
                _otpFocusNodes[index - 1].requestFocus();
              }
            },
            style: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400, color: color.daisyWareframeColors.black),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              counterText: '',
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(dynamic textStyle, dynamic color) {

    final String buttonText = switch (_step) {
      _Step.enterPassword => _passwordsFilled ? 'Confirm' : 'Proceed',
      _Step.otpVerification => 'Proceed',
      _Step.otpSuccess => 'Proceed',
    };

    return Padding(
      padding: EdgeInsets.only(top: 20.h),
      child: CustomButton(
        onPressed:  _onButtonTap,
        borderRadius: 40.r,
        buttonColor: Colors.white,
        height: 58.h,
        width: double.infinity,
        enableShadow: true,
        child: Text(
          buttonText,
          style: _passwordsFilled ? textStyle.body.pRBody20 : textStyle.body.pRBody20.copyWith(color: color.textColors.textHintOldSilver),
        ),
      ),
    );
  }
}
