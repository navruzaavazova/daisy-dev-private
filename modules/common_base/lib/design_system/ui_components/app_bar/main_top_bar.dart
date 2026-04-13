import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MainTopBar extends StatelessWidget {
  const MainTopBar({
    super.key,
    required this.title,
    required this.back,
    required this.icon,
  });
  final String title;
  final VoidCallback back;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: back,
          child: CommonContainer(
            width: 53.w,
            height: 53.h,
            borderRadius: 26.5,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Padding(
                padding: EdgeInsets.all(8),
                child: asset.arrowLeft.svg(
                  width: 18.w,
                  height: 18.h,
                ),
              ),
            ),
          ),
        ),
        Text(
          title,
          style: textStyle.body.cDMBody24,
        ),
        CommonContainer(
          width: 53.w,
          height: 53.h,
          borderRadius: 26.5,
          borderColor: color.button.bgSecondary,
          bgColor: color.button.bgSub,
          child: icon,
        ),
      ],
    );
  }
}
