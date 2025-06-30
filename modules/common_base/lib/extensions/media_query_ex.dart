
import 'package:flutter/material.dart';

extension MediaQueryEx on BuildContext {
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
  EdgeInsets get padding => MediaQuery.of(this).padding;

  Size get screenSize => MediaQuery.sizeOf(this);
  Size get layoutSize {
    final sSize = screenSize;
    final vPadding = viewPadding;
    return Size(
      sSize.width - vPadding.horizontal,
      sSize.height - vPadding.vertical,
    );
  }

  Orientation get orientation => MediaQuery.of(this).orientation;
  bool get isLandscape => orientation == Orientation.landscape;
  bool get isPortrait => orientation == Orientation.portrait;

  double get shortestSide => screenSize.shortestSide;
  bool get isPhone => (shortestSide < 600);
  bool get isTablet => isSmallTablet || isLargeTablet;
  bool get isSmallTablet => (shortestSide >= 600);
  bool get isLargeTablet => (shortestSide >= 720);
}