import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionFree extends StatelessWidget {
  const SubscriptionFree({super.key, required this.upgradePlanFunc});
  final VoidCallback upgradePlanFunc;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;

    return Padding(
      padding: EdgeInsets.only(
        top: 20.h,
        bottom: 60.h,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          FreeOpportunities(
            aiFreeRequestCount: 10,
          ),
          Expanded(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 50.h, left: 20.w, right: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 80.h,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: SizedBox(
                          width: 197.w,
                          child: Text(
                            locale.upgradeToExtend,
                            style: textStyle.mBody22,
                          ),
                        ),
                      ),
                      CustomButton(
                        onPressed: upgradePlanFunc,
                        borderRadius: 15.r,
                        buttonColor: color.button.bgPrimary,
                        height: 54.h,
                        width: double.infinity,
                        child: Text(
                          locale.upgradePlan,
                          style: textStyle.mBody22.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 40,
                  right: -40,
                  child: Transform.rotate(
                    angle: -0.4,
                    child: icon.happyMainIcon.svg(
                      width: 125.w,
                      height: 122.h,
                    ),
                  ),
                ),
                Positioned(
                  top: 105.h,
                  right: 70.w,
                  child: image.zigzag.image(
                    width: 125.w,
                    height: 125.h,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
