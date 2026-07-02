import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class PaymentFail extends StatelessWidget {
  const PaymentFail({super.key, required this.resultFunc});
  final VoidCallback resultFunc;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          top: 32.h,
          left: 20.w,
          right: 20.w,
        ),
        child: Column(
          spacing: 27.h,
          children: [
            image.newAiPetal.image(
              fit: BoxFit.contain,
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 20.h,
              ),
              child: Text(
                locale.subscriptionHasNotBeenActivated,
                style: textStyle.heading.cDMHead24,
                textAlign: TextAlign.center,
              ),
            ),
            CustomButton(
              onPressed: resultFunc,
              borderRadius: 40.r,
              buttonColor: color.button.bgSecondary,
              height: 71.h,
              width: double.infinity,
              child: Text(
                locale.home,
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
