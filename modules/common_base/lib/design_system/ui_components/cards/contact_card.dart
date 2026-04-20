import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.toCall,
  });
  final String imageUrl;
  final String name;
  final VoidCallback toCall;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    return Row(
      spacing: 16.w,
      children: [
        Expanded(
          child: CommonContainer(
            borderRadius: 20.r,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSecondary,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 14.h,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10.w,
                children: [
                  CustomAvatar(
                    imageUrl: imageUrl,
                    size: 48.w,
                  ),
                  Text(
                    name,
                    style: textStyle.body.sfSBBody16,
                  ),
                ],
              ),
            ),
          ),
        ),
        GlowingButton(
          onPressed: () {},
          borderRadius: 32.5.r,
          height: 64.h,
          width: 64.w,
          glassColor: color.button.callGreen.withValues(alpha: 0.7),
          child: Padding(
            padding: EdgeInsets.all(22.w),
            child: icon.icCall.svg(
              width: 24.w,
              height: 24.h,
              color: color.button.bgSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
