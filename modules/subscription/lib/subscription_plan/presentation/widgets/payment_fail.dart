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
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          children: [
            const Spacer(),
            image.newAiPetal.image(
              width: 240.w,
              height: 240.h,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 32.h),
            Text(
              locale.failed,
              style: textStyle.heading.cDSBHead36,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            // Главное, что должен унести пользователь: деньги не списаны.
            Text(
              locale.paymentFailedDescription,
              style: textStyle.body.sfRBody16.copyWith(
                color: color.textColors.textSub600,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            CustomButton(
              onPressed: resultFunc,
              borderRadius: 40.r,
              buttonColor: color.bgColors.bgWhite,
              height: 71.h,
              width: double.infinity,
              child: Center(
                child: Text(
                  locale.tryAgain,
                  style: textStyle.body.sfMBody20,
                ),
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
