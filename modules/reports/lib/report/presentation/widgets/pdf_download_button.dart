import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PdfDownloadButton extends StatelessWidget {
  const PdfDownloadButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 12.h,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.button.bgPrimary,
              color.button.bgPrimary.withValues(alpha: 0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: color.button.greenBorder.withValues(alpha: 0.7),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              SizedBox(
                width: 16.w,
                height: 16.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: color.textColors.textWhite,
                ),
              )
            else
              Icon(
                Icons.download_rounded,
                color: color.textColors.textWarmBlack,
                size: 20.sp,
              ),
            SizedBox(width: 8.w),
            Text(
              isLoading ? 'Generating...' : 'Download PDF',
              style: textStyle.body.sbBody14.copyWith(
                color: color.textColors.textWarmBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
