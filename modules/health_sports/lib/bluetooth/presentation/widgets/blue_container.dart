import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class BlueContainer extends StatelessWidget {
  const BlueContainer({
    super.key,
    required this.image,
    required this.title,
    required this.actionTitle,
    this.onTap,
  });

  final Widget image;
  final String title;
  final String actionTitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: double.infinity,
      height: 159.h,
      borderRadius: 10.r,
      borderColor: color.containerColors.gray200,
      bgColor: color.containerColors.gray50,
      child: Padding(
        padding: EdgeInsets.only(
          top: 24.h,
          left: 24.w,
          right: 24.w,
          bottom: 12.h,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            image,
            SizedBox(height: 16.h),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: textStyle.body.cDMBody14.copyWith(
                color: color.textColors.textBlack.withValues(alpha: 0.6),
              ),
            ),
            SizedBox(height: 14.h),
            GestureDetector(
              onTap: onTap,
              child: Container(
                height: 32.h,
                constraints: BoxConstraints(minWidth: 101.w),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                decoration: BoxDecoration(
                  color: color.button.info50,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(
                    color: color.textColors.textBlack.withValues(alpha: 0.1),
                  ),
                ),
                child: Text(
                  actionTitle,
                  style: textStyle.body.sfMBody14.copyWith(
                    color: color.textColors.textBlack,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
