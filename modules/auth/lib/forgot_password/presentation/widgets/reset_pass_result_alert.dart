import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ResetPassResultAlert extends StatelessWidget {
  const ResetPassResultAlert({super.key, required this.goSignIn, this.isSuccess});
  final VoidCallback goSignIn;
  final bool? isSuccess;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles.body;
    return CommonAlert(
      navigateTo: goSignIn,
      content: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
        ),
        child: Center(
          child: Text(
            locale.passwordChanged,
            style: textStyle.cDMBody16,
            textAlign: TextAlign.center,
          ),
        ),
      ),
      icon: const SuccessCheck(),
      buttonText: locale.goToSignIn,
    );
  }
}
