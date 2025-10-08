import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AddEventButton extends StatelessWidget {
  const AddEventButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final color = context.themes.colors;
    return Positioned(
      top: 0.h,
      right: 0.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.button.bgPrimary,
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 6.w,
            vertical: 6.h,
          ),
          child: GestureDetector(
            onTap: onPressed,
            child: asset.plus.svg(
              width: 15.w,
              height: 15.h,
            ),
          ),
        ),
      ),
    );
  }
}
