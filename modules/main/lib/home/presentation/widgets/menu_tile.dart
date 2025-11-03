import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MenuTile extends StatelessWidget {
  final Widget? icon;
  final String title;
  final bool locked;
  final VoidCallback? onTap;

  const MenuTile({super.key,
    required this.title,
    this.icon,
    this.locked = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            SizedBox(width: 11.w),
            if (icon != null) ...[
              icon!,
              SizedBox(width: 7.w),
            ],
            Text(
              title,
              style: textStyle.body.mBody14.copyWith(
                color: color.textColors.textWhite,
              ),
            ),
            if (locked)
              Icon(
                Icons.lock,
                size: 14.w,
                color: color.button.bgSecondary,
              ),
          ],
        ),
      ),
    );
  }
}
