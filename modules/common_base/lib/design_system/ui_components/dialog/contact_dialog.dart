import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ContactDialog extends StatelessWidget {
  const ContactDialog({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.toCall,
  });
  final String name;
  final String imageUrl;
  final VoidCallback toCall;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.commonLocale;

    return Material(
      color: color.colorTransparent.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 24.w,
              right: 24.w,
              bottom: 34.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.family,
                  style: textStyle.body.cDSBBody24.copyWith(
                    color: color.textColors.textWhite,
                  ),
                ),
                Text(
                  locale.swipeFromLeftToMarkAsComplete,
                  style: textStyle.body.sfLBody14.copyWith(
                    color: color.textColors.textWhite,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 13.h,
                  ),
                  child: ContactCard(
                    imageUrl: imageUrl,
                    name: name,
                    toCall: toCall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
