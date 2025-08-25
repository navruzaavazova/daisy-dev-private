import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class RenewSheet extends StatelessWidget {
  const RenewSheet({super.key, required this.renewFunc});
  final VoidCallback renewFunc;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Padding(
      padding: EdgeInsets.only(
        top: 20.h,
        bottom: 40.h,
        left: 18.w,
        right: 18.w,
      ),
      child: Column(
        spacing: 15.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          asset.mainIcon.svg(
            width: 98.w,
            height: 91.h,
          ),
          Text(
            locale.renewYourSubscription,
            style: textStyle.body.sbBody20,
          ),
          Text(
            locale.keepEnjoying,
            style: textStyle.body.rBody14,
          ),
          CustomButton(
            onPressed: renewFunc,
            borderRadius: 15.r,
            buttonColor: color.button.bgPrimary,
            height: 48.h,
            width: double.infinity,
            child: Text(
              locale.renew,
              style: textStyle.body.mBody20.copyWith(
                color: color.textColors.textWarmBlack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
