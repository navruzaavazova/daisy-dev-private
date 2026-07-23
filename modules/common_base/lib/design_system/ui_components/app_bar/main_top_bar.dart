import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:notification/notification.dart';

class MainTopBar extends StatelessWidget implements PreferredSizeWidget {
  const MainTopBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.icon,
    this.isNotificationEnabled = false,
    this.onNotificationTap,
    this.notificationRefresh,
    this.automaticallyImplyLeading = true,
  });

  final String title;
  final VoidCallback? onBackPressed;
  final Widget? icon;

  /// Показывает [UnreadCountBadge] в правом слоте вместо [icon].
  ///
  /// Зависимость от `notification` заперта здесь, в дизайн-системе (которая
  /// и так зависит от него) — фича-экраны включают бейдж одним флагом, не
  /// импортируя пакет уведомлений. Навигацию отдаём наружу через
  /// [onNotificationTap], чтобы не вшивать роут в базовый компонент.
  final bool isNotificationEnabled;
  final VoidCallback? onNotificationTap;

  /// Прокидывается в [UnreadCountBadge]: по тику этого [Listenable] бейдж
  /// перезапрашивает счётчик. Экран бьёт по нему в своём resume-хуке.
  final Listenable? notificationRefresh;
  final bool automaticallyImplyLeading;

  // Chrome dimensions are intentionally FIXED (no `.w`/`.h`): the back button,
  // trailing icon slot and paddings must not scale with the screen. Only the
  // title text scales (its style carries `.sp`). This keeps the bar a constant
  // size across devices and lets it grow only to fit a second line of text.
  static const double _itemSize = 65;
  static const double _horizontalPadding = 26;
  static const double _verticalPadding = 8;
  static const double _titlePadding = 11.5;
  static const double _backIconSize = 18;
  static const double _backIconPadding = 16;

  /// Reconstruction of `textStyles.body.cDMBody24` used purely to measure the
  /// title's height in [preferredSize] (which has no [BuildContext]). Only the
  /// metrics-affecting fields matter; colour is irrelevant here. The title is
  /// the one element allowed to scale, so its size keeps the `.sp`.
  TextStyle get _titleStyle => TextStyle(
        fontFamily: FontFamily.clashDisplay,
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
      );

  /// Width the centre title actually gets: the real screen width minus the outer
  /// padding, the two fixed side slots (back + icon, each reserved even when
  /// absent) and the title's own padding.
  double get _titleMaxWidth =>
      ScreenUtil().screenWidth -
      (2 * _horizontalPadding) -
      (2 * _itemSize) -
      (2 * _titlePadding);

  /// The accessibility text scale in effect, read without a [BuildContext] so it
  /// can be applied while measuring — otherwise large-text users would wrap to a
  /// second line that the measured (unscaled) height wouldn't account for.
  TextScaler get _textScaler {
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    if (view == null) return TextScaler.noScaling;
    return MediaQueryData.fromView(view).textScaler;
  }

  /// Height the bar needs = the taller of the side buttons vs. the title block,
  /// plus the bar's own outer vertical padding. The `+ 2 * _verticalPadding` is
  /// the crucial bit: without it the content is taller than the box and the
  /// title clips — even on a single line (its 11.5 padding makes the block
  /// taller than the room left after the outer padding). A one-line title keeps
  /// the bar at its base height; a wrapped title grows it just enough, with the
  /// fixed-size buttons centred.
  double get _resolvedHeight {
    var rowHeight = _itemSize;
    if (_titleMaxWidth > 0) {
      final painter = TextPainter(
        text: TextSpan(text: title, style: _titleStyle),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
        textScaler: _textScaler,
        maxLines: 2,
      )..layout(maxWidth: _titleMaxWidth);
      final titleBlock = painter.height + (2 * _titlePadding);
      painter.dispose();
      if (titleBlock > rowHeight) rowHeight = titleBlock;
    }
    return rowHeight + (2 * _verticalPadding);
  }

  @override
  Size get preferredSize => Size.fromHeight(_resolvedHeight);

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
        padding: const EdgeInsets.symmetric(
          horizontal: _horizontalPadding,
          vertical: _verticalPadding,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (showBack)
              GestureDetector(
                onTap: onBackPressed ?? () => Navigator.maybePop(context),
                child: CommonContainer(
                  width: _itemSize,
                  height: _itemSize,
                  borderRadius: _itemSize / 2,
                  borderColor: color.button.bgSecondary,
                  bgColor: color.button.bgSub,
                  child: Padding(
                    padding: const EdgeInsets.all(_backIconPadding),
                    child: asset.arrowLeft.svg(
                      width: _backIconSize,
                      height: _backIconSize,
                    ),
                  ),
                ),
              )
            else
              const SizedBox(width: _itemSize),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(_titlePadding),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle.body.cDMBody24,
                ),
              ),
            ),
            if (isNotificationEnabled)
              CommonContainer(
                width: _itemSize,
                height: _itemSize,
                borderRadius: _itemSize / 2,
                borderColor: color.button.bgSecondary,
                bgColor: color.button.bgSub,
                child: Center(
                  child: UnreadCountBadge(
                    onTap: onNotificationTap,
                    refreshSignal: notificationRefresh,
                  ),
                ),
              )
            else if (icon != null)
              CommonContainer(
                width: _itemSize,
                height: _itemSize,
                borderRadius: _itemSize / 2,
                borderColor: color.button.bgSecondary,
                bgColor: color.button.bgSub,
                child: icon!,
              )
            else
              const SizedBox(width: _itemSize),
          ],
        ),
      ),
    );
  }
}
