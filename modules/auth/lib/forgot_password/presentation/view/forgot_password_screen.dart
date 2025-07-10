import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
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
  TextEditingController emailController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
        body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        assets.happyMainIcon.svg(),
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
        ),
        Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: CustomButton(
            onPressed: () {
              showModalBottomSheet(
                  context: context,
                  builder: (_) {
                    return OtpBottomSheet(otpController: otpController);
                  });
            },
            borderRadius: 28.r,
            buttonColor: color.button.bgPrimary,
            height: 40.h,
            width: double.infinity,
            child: Text(
              locale.signIn,
              style: textStyle.body.mBody14.copyWith(
                color: color.textColors.textWarmBlack,
              ),
            ),
          ),
        ),
      ],
    ));
  }
}
