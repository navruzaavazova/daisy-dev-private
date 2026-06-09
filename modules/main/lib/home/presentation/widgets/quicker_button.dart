import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class QuickerButton extends StatelessWidget {
  const QuickerButton(
      {super.key,
      required this.onPressed,
      required this.title,
      required this.image});
  final VoidCallback onPressed;
  final String title;
  final AssetGenImage image;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CustomButton(
      onPressed: onPressed,
      borderRadius: 40.r,
      height: 97.h,
      width: double.infinity,
      buttonColor: const Color.fromARGB(255, 15, 117, 28).withValues(alpha: 0.2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 35.w,
              right: 27.w,
            ),
            child: image.image(
              width: 45.5.w,
              height: 40.6.h,
            ),
          ),
          Text(
            title,
            style: textStyle.body.cDMBody24.copyWith(
              color: color.textColors.textWhite,
            ),
          ),
        ],
      ),
    );
  }
}
