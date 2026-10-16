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
    this.enabled = true,
  });

  final VoidCallback onTap;
  final String title;
  final String subtitle;
  final Widget icon;

  /// When true the button is rendered as a destructive action: the icon and
  /// title are centered, painted in red, without subtitle and trailing chevron.
  final bool isDestructive;

  /// When false the button is non-interactive: tap is ignored, the content is
  /// dimmed (via color alpha) and a "Soon" badge replaces the chevron. Used for
  /// features that are still in development.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: CommonContainer(
        width: double.infinity,
        height: 76.h,
        borderRadius: 20.r,
        borderColor: color.button.bgSecondary,
        bgColor: enabled
            ? color.button.bgSub300
            : color.button.bgSub300.withValues(alpha: 0.4),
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
                      width: 48.r,
                      height: 48.r,
                      borderRadius: 40.r,
                      borderColor: color.button.bgSecondary,
                      bgColor: enabled
                          ? color.button.bgSecondary
                          : color.button.bgSecondary.withValues(alpha: 0.5),
                      // Center loosens the tight constraints so the icon keeps
                      // its own size instead of being squeezed by padding
                      child: Center(child: icon),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: textStyle.body.cDMBody16.copyWith(
                            color: enabled
                                ? null
                                : color.textColors.textGray600,
                          ),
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
                    if (enabled)
                      asset.chevronRight.svg(
                        width: 20.w,
                        height: 20.h,
                      )
                    else
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: color.button.bgSecondary.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          'Soon',
                          style: textStyle.body.sfRBody12.copyWith(
                            color: color.textColors.textGray600,
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
