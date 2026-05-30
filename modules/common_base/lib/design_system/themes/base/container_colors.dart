import 'package:flutter/material.dart';

abstract class ContainerColors {
  Color get bgColor;

  Color get greenBorderColor;

  Color get pastelBgColor;

  Color get pantoneBgColor;

  List<Color> get bgGradient;

  Color get lavender;

  Color get sage;

  Color get sky;

  Color get olive;

  List<Color> get subcategoryPalette => [lavender, sage, sky, olive];
}
