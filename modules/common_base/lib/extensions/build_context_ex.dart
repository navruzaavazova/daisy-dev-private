import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

extension BuildContextEx on BuildContext {
  DaisyThemeExtension get themes =>
      Theme.of(this).extension<DaisyThemeExtension>() ?? greenThemeExtension;
}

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

extension PlatformExtension on BuildContext {
  TargetPlatform getTargetPlatform() {
    return Theme.of(this).platform;
  }
}
