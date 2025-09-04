import 'package:flutter/material.dart';
import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPro extends StatelessWidget {
  const SubscriptionPro({
    super.key,
    required this.back,
    required this.expirationDate,
    required this.navigateToHome,
  });
  final VoidCallback back;
  final VoidCallback navigateToHome;
  final DateTime? expirationDate;

  String formatter(DateTime date) {
    final format = Formatter.shortDateFormat.format(date);
    return format;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.only(
        top: 20.h,
        bottom: 35.h,
        left: 10.w,
        right: 10.w,
      ),
      child: Column(
        spacing: 10.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 18.w,
            ),
            child: Text(
              locale.subscriptionOpportunity,
              style: textStyle.body.sbBody20,
            ),
          ),
          CommonContainer(
            borderRadius: 15.r,
            borderColor: color.containerColors.greenBorderColor,
            bgColor: color.colorTransparent.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 15.h,
                horizontal: 20.w,
              ),
              child: SubscriptionOpportunity(),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 18.w,
            ),
            child: Text(
              locale.subscriptionDetail,
              style: textStyle.body.sbBody20,
            ),
          ),
          CommonContainer(
            borderRadius: 15.r,
            borderColor: color.containerColors.greenBorderColor,
            bgColor: color.colorTransparent.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 15.h,
                horizontal: 20.w,
              ),
              child: SubscriptionDetail(
                navigateToHome: navigateToHome,
                expirationDate: formatter(
                  expirationDate ?? DateTime.now(),
                ),
                back: back,
              ),
            ),
          )
        ],
      ),
    );
  }
}
