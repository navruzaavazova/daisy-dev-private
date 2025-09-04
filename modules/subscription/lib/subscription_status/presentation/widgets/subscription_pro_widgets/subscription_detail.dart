import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionDetail extends StatelessWidget {
  const SubscriptionDetail({
    super.key,
    required this.expirationDate,
    required this.back,
    required this.navigateToHome,
  });
  final String expirationDate;
  final VoidCallback back;
  final VoidCallback navigateToHome;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Column(
      children: [
        DetailRow(
          text: '${locale.planExpirationDate}:',
          child: Text(
            expirationDate,
            style: textStyle.body.sbBody14,
          ),
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        GestureDetector(
          onTap: () => showModalBottomSheet(
            backgroundColor: color.containerColors.bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  28.r,
                ),
                topRight: Radius.circular(28.r),
              ),
            ),
            context: context,
            builder: (context) {
              return RenewSheet();
            },
          ),
          child: DetailRow(
            text: locale.renewMySubscription,
            child: asset.chevronRight.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        GestureDetector(
          onTap: () => showDialog(
            context: context,
            builder: (context) {
              return CancelDialog(
                back: back,
                navigateToHome: navigateToHome,
              );
            },
          ),
          child: DetailRow(
            text: locale.cancelSubscription,
            child: asset.chevronRight.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
        ),
      ],
    );
  }
}
