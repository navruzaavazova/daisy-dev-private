import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AccountButton extends StatelessWidget {
  const AccountButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isDestructive = false,
  });

  final VoidCallback onTap;
  final String title;
  final String subtitle;
  final Widget icon;

  /// When true the button is rendered as a destructive action: the icon and
  /// title are centered, painted in red, without subtitle and trailing chevron.
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return GestureDetector(
      onTap: onTap,
      child: CommonContainer(
        width: double.infinity,
        height: 76.h,
        borderRadius: 20.r,
        borderColor: color.button.bgSecondary,
        bgColor: color.button.bgSub300,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 13.h,
          ),
          child: isDestructive
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10.w,
                  children: [
                    icon,
                    Text(
                      title,
                      style: textStyle.body.cDMBody16.copyWith(
                        color: color.textColors.textRed400,
                      ),
                    ),
                  ],
                )
              : Row(
            spacing: 10.w,
            children: [
              CommonContainer(
                width: 48.w,
                height: 48.h,
                borderRadius: 40.r,
                borderColor: color.button.bgSecondary,
                bgColor: color.button.bgSecondary,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: icon,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: textStyle.body.cDMBody16,
                  ),
                  Text(
                    subtitle,
                    style: textStyle.body.sfRBody12.copyWith(
                      color: color.textColors.textGray600,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              asset.chevronRight.svg(
                width: 20.w,
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
