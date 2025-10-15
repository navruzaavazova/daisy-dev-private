import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AddEventTile extends StatelessWidget {
  const AddEventTile({
    super.key,
    required this.toAddEvent,
    required this.addEventName
  });
  final VoidCallback toAddEvent;
  final String addEventName;

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        vertical: 18.h,
        horizontal: 18.w,
      ),
      child: Row(
        spacing: 20.w,
        children: [
          GestureDetector(
            onTap: toAddEvent,
            child: CommonContainer(
              borderRadius: 12.r,
              width: 44.w,
              height: double.infinity,
              borderColor: color.colorTransparent.transparent,
              bgColor: color.button.bgPrimary,
              child: Padding(
                padding: const EdgeInsets.all(13.0),
                child: icon.plus.svg(),
              ),
            ),
          ),
          Text(
            addEventName,
            style: textStyle.body.rBody16.copyWith(
              color: color.textColors.textWhite.withValues(
                alpha: 0.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
