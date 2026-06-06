import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MainTopBar extends StatelessWidget implements PreferredSizeWidget {
  const MainTopBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.icon,
    this.automaticallyImplyLeading = true,
  });

  final String title;

  /// Override for the back button tap. If null and the route can pop,
  /// the back button calls [Navigator.maybePop] automatically.
  final VoidCallback? onBackPressed;

  /// Optional widget rendered inside the trailing circular slot. When null,
  /// an empty slot of the same size is reserved to keep [title] centered.
  final Widget? icon;

  /// Mirrors [AppBar.automaticallyImplyLeading]: when false the back button
  /// is hidden even if the route can pop.
  final bool automaticallyImplyLeading;

  static const double _itemSize = 53;
  static const double _horizontalPadding = 26;

  @override
  Size get preferredSize => Size.fromHeight(_itemSize.h);

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final showBack =
        automaticallyImplyLeading && (onBackPressed != null || canPop);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: _horizontalPadding.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showBack)
              GestureDetector(
                onTap: onBackPressed ?? () => Navigator.maybePop(context),
                child: CommonContainer(
                  width: _itemSize.w,
                  height: _itemSize.h,
                  borderRadius: _itemSize / 2,
                  borderColor: color.button.bgSecondary,
                  bgColor: color.button.bgSub,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: asset.arrowLeft.svg(
                      width: 18.w,
                      height: 18.h,
                    ),
                  ),
                ),
              )
            else
              SizedBox(width: _itemSize.w),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(11.5),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: textStyle.body.cDMBody24,
                ),
              ),
            ),
            if (icon != null)
              CommonContainer(
                width: _itemSize.w,
                height: _itemSize.h,
                borderRadius: _itemSize / 2,
                borderColor: color.button.bgSecondary,
                bgColor: color.button.bgSub,
                child: icon!,
              )
            else
              SizedBox(width: _itemSize.w),
          ],
        ),
      ),
    );
  }
}
