import 'package:flutter/material.dart';

abstract class ContainerColors {
  Color get bgColor;

  Color get greenBorderColor;

  Color get pastelBgColor;

  Color get pantoneBgColor;

  List<Color> get bgGradient;

  Color get pinkHealth;

  Color get purpleHealth;

  Color get greenHealth;

  Color get yellowHealth;

  Color get gray50;

  Color get gray200;

  Color get brown100;

  Color get bgWeak50;
  Color get lavender;

  Color get sage;

  Color get sky;

  Color get olive;

  /// Hairline border for cards / input fields on light surfaces.
  Color get strokeSoftBorder;

  /// Tinted fill + border for a selected secondary chip (e.g. the chosen
  /// quick-suggestion on the Plan Meet-up screen).
  Color get secondarySoftBg;

  Color get secondaryBorder;

  List<Color> get subcategoryPalette => [lavender, sage, sky, olive];
}
