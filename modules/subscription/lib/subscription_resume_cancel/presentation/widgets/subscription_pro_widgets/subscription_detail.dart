import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionDetail extends StatelessWidget {
  const SubscriptionDetail(
      {super.key,
      required this.expirationDate,
      required this.back,
      required this.cancelFunc,
      required this.renewFunc});
  final String expirationDate;
  final VoidCallback back;
  final VoidCallback cancelFunc;
  final VoidCallback renewFunc;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Column(
      children: [
        DetailRow(
          text: locale.planExpirationDate,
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
              return RenewSheet(
                renewFunc: renewFunc,
              );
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
              return CustomDialog(
                borderColor: color.containerColors.greenBorderColor,
                bgColor: color.containerColors.bgColor,
                title: locale.areYouSureCancel,
                titleStyle: textStyle.body.sbBody14,
                subtitle: locale.noRefunds,
                subStyle: textStyle.body.rBody14,
                rightText: locale.yes,
                leftText: locale.no,
                buttonBgColor: color.button.bgPrimary,
                leftButton: back,
                rightButton: cancelFunc,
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
