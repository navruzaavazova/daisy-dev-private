import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({
    super.key,
    required this.resultFunc,
  });
  final VoidCallback resultFunc;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          top: 40.h,
          left: 20.w,
          right: 20.w,
        ),
        child: Column(
          spacing: 27.h,
          children: [
            SuccessStars(),
            Padding(
              padding: EdgeInsets.only(
                top: 20.h,
              ),
              child: Text(
                locale.subscriptionActivated,
                style: textStyle.body.mBody24,
                textAlign: TextAlign.center,
              ),
            ),
            CustomButton(
              onPressed: resultFunc,
              borderRadius: 15.r,
              buttonColor: color.button.bgPrimary,
              height: 48.h,
              width: double.infinity,
              child: Text(
                locale.veryCool,
                style: textStyle.body.mBody20.copyWith(
                  color: color.textColors.textWarmBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
