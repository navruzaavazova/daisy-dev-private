import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CircleMenu extends StatelessWidget {
  const CircleMenu({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;

    final icons = [
      icon.workIcon,
      icon.heartIcon,
      icon.homeIcon,
      icon.restIcon,
      icon.moneyIcon,
    ];

    return Container(
      color: color.colorTransparent.transparent,
      padding: EdgeInsets.symmetric(vertical: 27.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(icons.length, (index) {
          final displayIndex = index + 1; // индексация с 1
          final isSelected = selectedIndex == displayIndex;

          return GestureDetector(
            onTap: () => onSelected(displayIndex),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 46.h,
              width: 46.w,
              decoration: BoxDecoration(
                color: isSelected
                    ? color.button.bgSecondary
                    : color.colorTransparent.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.button.bgSecondary,
                  width: 1.w,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(11.w),
                child: icons[index].svg(
                  color: isSelected
                      ? color.bgColors.bgWarmBlack
                      : color.button.bgSecondary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
